# TaskBoard local server. Serves index.html, reads/writes tasks.json,
# shows local images, streams local videos and opens folders in Explorer. Localhost only.
$ErrorActionPreference = 'Stop'
$Root = $PSScriptRoot
$Port = 8787
$Url  = "http://localhost:$Port/"
$DataFile = Join-Path $Root 'tasks.json'
$MdFile   = Join-Path $Root 'TASKS.md'
$MediaDir = Join-Path $Root 'media'
$SyncFile = Join-Path $Root 'sync.json'   # optional: where to mirror a phone copy (see CLAUDE.md)
$Utf8 = New-Object System.Text.UTF8Encoding $false

function Open-App {
  $edge = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
            "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") |
          Where-Object { $_ -and (Test-Path $_) } | Select-Object -First 1
  if ($edge) { Start-Process $edge "--app=$Url" } else { Start-Process $Url }
}

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add($Url)
try { $listener.Start() } catch {
  # Already running (port taken): just open the window.
  if ($env:TASKBOARD_NO_BROWSER -ne '1') { Open-App }
  exit
}
if (-not (Test-Path $MediaDir)) { New-Item -ItemType Directory -Path $MediaDir | Out-Null }
Write-Host "TaskBoard running at $Url  (close this window to stop)"
if ($env:TASKBOARD_NO_BROWSER -ne '1') { Open-App }

$types = @{
  '.html'='text/html; charset=utf-8'; '.js'='text/javascript'; '.css'='text/css'
  '.json'='application/json; charset=utf-8'; '.md'='text/markdown; charset=utf-8'
  '.png'='image/png'; '.jpg'='image/jpeg'; '.jpeg'='image/jpeg'; '.gif'='image/gif'
  '.webp'='image/webp'; '.svg'='image/svg+xml'; '.mp4'='video/mp4'; '.webm'='video/webm'
  '.mov'='video/quicktime'; '.m4v'='video/mp4'
}
$mediaExt = '.png','.jpg','.jpeg','.gif','.webp','.svg','.mp4','.webm','.mov','.m4v'
$videoExt = '.mp4','.webm','.mov','.m4v'

function Send($ctx, [int]$code, [byte[]]$bytes, [string]$type) {
  $r = $ctx.Response
  $r.StatusCode = $code
  $r.ContentType = $type
  $r.Headers.Add('Cache-Control', 'no-store')
  $r.ContentLength64 = $bytes.Length
  if ($bytes.Length) { $r.OutputStream.Write($bytes, 0, $bytes.Length) }
  $r.OutputStream.Close()
}
function SendText($ctx, [int]$code, [string]$text, [string]$type = 'text/plain; charset=utf-8') {
  Send $ctx $code ($Utf8.GetBytes($text)) $type
}
function SendFile($ctx, [string]$path) {
  $ext = [IO.Path]::GetExtension($path).ToLower()
  $type = $types[$ext]; if (-not $type) { $type = 'application/octet-stream' }
  Send $ctx 200 ([IO.File]::ReadAllBytes($path)) $type
}
# Videos are streamed in pieces (HTTP Range), so big files play and seek
# without loading the whole file into memory or blocking the app.
function SendVideo($ctx, [string]$path) {
  $r = $ctx.Response
  $len = (Get-Item -LiteralPath $path).Length
  $type = $types[[IO.Path]::GetExtension($path).ToLower()]
  $fs = [IO.File]::Open($path, 'Open', 'Read', 'ReadWrite')
  try {
    $r.ContentType = $type
    $r.AddHeader('Accept-Ranges', 'bytes')
    $r.AddHeader('Cache-Control', 'no-store')
    $start = [int64]0; $count = $len
    $range = $ctx.Request.Headers['Range']
    if ($range -match '^bytes=(\d*)-(\d*)$') {
      if ($matches[1] -eq '') { $start = [Math]::Max([int64]0, $len - [int64]$matches[2]); $end = $len - 1 }
      else { $start = [int64]$matches[1]; if ($matches[2] -ne '') { $end = [int64]$matches[2] } else { $end = $len - 1 } }
      if ($start -ge $len) {
        $r.StatusCode = 416; $r.AddHeader('Content-Range', "bytes */$len"); $r.ContentLength64 = 0; return
      }
      $end = [Math]::Min($end, [Math]::Min($len - 1, $start + 8MB - 1))
      $count = $end - $start + 1
      $r.StatusCode = 206
      $r.AddHeader('Content-Range', "bytes $start-$end/$len")
    } else { $r.StatusCode = 200 }
    $r.ContentLength64 = $count
    [void]$fs.Seek($start, 'Begin')
    $buf = New-Object byte[] 65536
    $left = $count
    while ($left -gt 0) {
      $n = $fs.Read($buf, 0, [int][Math]::Min([int64]$buf.Length, $left))
      if ($n -le 0) { break }
      $r.OutputStream.Write($buf, 0, $n); $left -= $n
    }
  } finally { $fs.Close(); try { $r.OutputStream.Close() } catch {} }
}
function ReadBody($req) {
  $sr = New-Object IO.StreamReader($req.InputStream, $Utf8)
  $t = $sr.ReadToEnd(); $sr.Close(); return $t
}
function SafeName([string]$n) { return ($n -replace '[^A-Za-z0-9._-]', '_') }

while ($listener.IsListening) {
  $ctx = $listener.GetContext()
  $req = $ctx.Request
  try {
    $path = $req.Url.AbsolutePath
    $method = $req.HttpMethod
    # Writes need our custom header: a browser page on another site cannot send it
    # without a CORS preflight, which this server never approves.
    if ($method -ne 'GET' -and $req.Headers['X-TaskBoard'] -ne '1') { SendText $ctx 403 'forbidden'; continue }

    if ($method -eq 'GET' -and ($path -eq '/' -or $path -eq '/index.html')) {
      SendFile $ctx (Join-Path $Root 'index.html')
    }
    elseif ($method -eq 'GET' -and $path -eq '/api/data') {
      if (Test-Path $DataFile) { SendText $ctx 200 ([IO.File]::ReadAllText($DataFile, $Utf8)) 'application/json; charset=utf-8' }
      else { SendText $ctx 200 '{"version":1,"areas":[]}' 'application/json; charset=utf-8' }
    }
    elseif ($method -eq 'POST' -and $path -eq '/api/data') {
      $body = ReadBody $req
      if (-not $body.TrimStart().StartsWith('{')) { SendText $ctx 400 'not json'; continue }
      if (Test-Path $DataFile) { Copy-Item $DataFile (Join-Path $Root 'tasks.backup.json') -Force }
      [IO.File]::WriteAllText($DataFile, $body, $Utf8)
      SendText $ctx 200 'ok'
    }
    elseif ($method -eq 'GET' -and $path -eq '/api/sync') {
      if (Test-Path $SyncFile) { SendText $ctx 200 ([IO.File]::ReadAllText($SyncFile, $Utf8)) 'application/json; charset=utf-8' }
      else { SendText $ctx 200 '{}' 'application/json; charset=utf-8' }
    }
    elseif ($method -eq 'POST' -and $path -eq '/api/mirror') {
      # Writes the phone copy (prepared by the app) to the one file named in sync.json, nowhere else.
      if (-not (Test-Path $SyncFile)) { SendText $ctx 404 'sync off'; continue }
      $target = (ConvertFrom-Json ([IO.File]::ReadAllText($SyncFile, $Utf8))).file
      if (-not $target -or -not [IO.Path]::IsPathRooted($target)) { SendText $ctx 400 'no file in sync.json'; continue }
      $dir = Split-Path $target -Parent
      if (-not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
      [IO.File]::WriteAllText($target, (ReadBody $req), $Utf8)
      SendText $ctx 200 'ok'
    }
    elseif ($method -eq 'POST' -and $path -eq '/api/markdown') {
      [IO.File]::WriteAllText($MdFile, (ReadBody $req), $Utf8)
      SendText $ctx 200 'ok'
    }
    elseif ($method -eq 'POST' -and $path -eq '/api/upload') {
      $name = SafeName $req.QueryString['name']
      if ($mediaExt -notcontains [IO.Path]::GetExtension($name).ToLower()) { SendText $ctx 400 'type not allowed'; continue }
      $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
      $dest = Join-Path $MediaDir "$stamp-$name"
      $fs = [IO.File]::Create($dest); $req.InputStream.CopyTo($fs); $fs.Close()
      SendText $ctx 200 ("media/" + [IO.Path]::GetFileName($dest))
    }
    elseif ($method -eq 'POST' -and $path -eq '/api/open') {
      $p = $req.QueryString['path']
      if ($p -match '^https?://') { Start-Process $p; SendText $ctx 200 'ok' }
      else {
        if (-not [IO.Path]::IsPathRooted($p)) { $p = Join-Path $Root $p }
        if (Test-Path -LiteralPath $p) {
          if (Test-Path -LiteralPath $p -PathType Leaf) { Start-Process explorer.exe "/select,`"$p`"" }
          else { Start-Process explorer.exe "`"$p`"" }
          SendText $ctx 200 'ok'
        } else { SendText $ctx 404 'path not found' }
      }
    }
    elseif ($method -eq 'GET' -and $path -eq '/local') {
      $p = $req.QueryString['p']
      if (-not [IO.Path]::IsPathRooted($p)) { $p = Join-Path $Root $p }
      $ext = [IO.Path]::GetExtension($p).ToLower()
      if ($mediaExt -contains $ext -and (Test-Path -LiteralPath $p -PathType Leaf)) {
        if ($videoExt -contains $ext) { SendVideo $ctx $p } else { SendFile $ctx $p }
      }
      else { SendText $ctx 404 'not found' }
    }
    elseif ($method -eq 'GET' -and $path -eq '/api/videos') {
      # Lists the video files in a linked folder (3 levels deep, newest 300). Read-only.
      $p = $req.QueryString['path']
      if (-not $p -or -not [IO.Path]::IsPathRooted($p) -or -not (Test-Path -LiteralPath $p -PathType Container)) { SendText $ctx 404 'folder not found'; continue }
      $base = $p.TrimEnd('\','/').Length
      $files = @(Get-ChildItem -LiteralPath $p -Recurse -Depth 3 -File -ErrorAction SilentlyContinue |
        Where-Object { $videoExt -contains $_.Extension.ToLower() } |
        Sort-Object LastWriteTime -Descending | Select-Object -First 300 |
        ForEach-Object { [ordered]@{ path = $_.FullName; rel = $_.FullName.Substring($base).TrimStart('\','/'); mb = [Math]::Round($_.Length / 1MB, 1); date = $_.LastWriteTime.ToString('yyyy-MM-dd') } })
      SendText $ctx 200 (ConvertTo-Json -InputObject $files -Depth 3 -Compress) 'application/json; charset=utf-8'
    }
    elseif ($method -eq 'GET' -and $path.StartsWith('/media/')) {
      $f = Join-Path $MediaDir (SafeName ([Uri]::UnescapeDataString($path.Substring(7))))
      if (Test-Path -LiteralPath $f -PathType Leaf) {
        if ($videoExt -contains [IO.Path]::GetExtension($f).ToLower()) { SendVideo $ctx $f } else { SendFile $ctx $f }
      } else { SendText $ctx 404 'not found' }
    }
    else { SendText $ctx 404 'not found' }
  } catch {
    try { SendText $ctx 500 $_.Exception.Message } catch {}
  }
}
