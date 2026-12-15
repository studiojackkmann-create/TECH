# TaskBoard local server. Serves index.html, reads/writes tasks.json,
# shows local images and opens folders in Explorer. Localhost only.
$ErrorActionPreference = 'Stop'
$Root = $PSScriptRoot
$Port = 8787
$Url  = "http://localhost:$Port/"
$DataFile = Join-Path $Root 'tasks.json'
$MdFile   = Join-Path $Root 'TASKS.md'
$MediaDir = Join-Path $Root 'media'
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
  '.mov'='video/quicktime'
}
$mediaExt = '.png','.jpg','.jpeg','.gif','.webp','.svg','.mp4','.webm','.mov'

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
      if ($mediaExt -contains [IO.Path]::GetExtension($p).ToLower() -and (Test-Path -LiteralPath $p -PathType Leaf)) { SendFile $ctx $p }
      else { SendText $ctx 404 'not found' }
    }
    elseif ($method -eq 'GET' -and $path.StartsWith('/media/')) {
      $f = Join-Path $MediaDir (SafeName ([Uri]::UnescapeDataString($path.Substring(7))))
      if (Test-Path -LiteralPath $f -PathType Leaf) { SendFile $ctx $f } else { SendText $ctx 404 'not found' }
    }
    else { SendText $ctx 404 'not found' }
  } catch {
    try { SendText $ctx 500 $_.Exception.Message } catch {}
  }
}
