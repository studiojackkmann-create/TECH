# TaskBoard (JA's task tracker)

Double-click `TaskBoard.bat`. It starts a tiny local server (Windows PowerShell, nothing to install) and opens the board in an Edge app window at http://localhost:8787. Close the minimised "TaskBoard server" window to stop it.

**For Claude Code:** `tasks.json` is the single source of truth. Read it to know what JA is working on; edit it to add or tick off tasks. The app picks up your changes when JA clicks back into its window. `TASKS.md` is a readable copy the app rewrites on every save: read it if you like, but never edit it. `tasks.backup.json` is the version before the last save.

## Structure

```
area  (PERSONAL, WORK)              shown as "PERSONAL //"
 └ project  (HOME, DEVIANTART)      a card on the home screen
    └ folder  (Measure, Shelf)      a sub-folder; click it and the list moves left, detail shows right
```

A project and a folder have the same fields, so a project's own "Overview" works like a folder.

## tasks.json format

```json
{
  "version": 1,
  "updated": "2026-12-15T12:00:00.000Z",
  "areas": [
    {
      "id": "personal", "name": "Personal",
      "projects": [
        {
          "id": "home", "name": "Home", "status": "todo",
          "notes": "free text",
          "tasks":   [ { "text": "Measure the alcove", "done": false } ],
          "links":   [ { "label": "Plans", "path": "H:\\My Drive\\AI\\home" } ],
          "visuals": [ { "src": "media/20261215-120000-shelf.jpg", "caption": "" } ],
          "folders": [
            { "id": "shelf", "name": "Shelf", "status": "doing",
              "notes": "", "tasks": [], "links": [], "visuals": [] }
          ]
        }
      ]
    }
  ]
}
```

Rules when editing by hand or as Claude:
- `id`: lowercase-with-dashes, unique among its siblings. Used in the URL (`#home/shelf`).
- `status`: `todo`, `doing` or `done`.
- `links[].path`: a Windows folder or file path (opens in Explorer) or an `https://` URL.
- `visuals[].src`: `media/<file>` (inside this folder), a full Windows path to an image/video, or an `https://` URL. Images: png, jpg, gif, webp, svg. Video: mp4, webm, mov.
- **Watch panel:** links that are Google Drive files (`drive.google.com/file/d/...`), Drive folders, or local video files show in a player at the top of the right-hand panel, so JA can watch footage without leaving the app. Link the actual video files (Drive file URLs) when you want them watchable. Local folder links get a "Find videos in linked folders" button (lists mp4/mov/webm/m4v, 3 levels deep).
- Keep it valid JSON (escape backslashes in paths: `H:\\My Drive`). The app saves with 2-space indents.
- Don't invent tasks for JA. Add what JA says; ask if unsure.

## Files

| File | What |
|---|---|
| `TaskBoard.bat` | Launcher |
| `server.ps1` | Local server (localhost only, port 8787). Reads/writes `tasks.json`, serves images, streams local videos (HTTP Range), lists videos in a folder (`/api/videos`), opens folders in Explorer. |
| `index.html` | The app (one file, no dependencies) |
| `tasks.json` | The data |
| `TASKS.md` | Generated readable copy |
| `sync.json` | Phone sync: the file the app mirrors the board to (hex-encoded JSON), and any area ids to skip |
| `phone/` | The phone page (published as a claude.ai artifact). It reads the mirror through JA's Google Drive connector. |

## Phone view

On every save (and on start), the app writes a copy of the board to the file named in `sync.json`
(`G:\\My Drive\\TaskBoard\\TaskBoard-phone.txt`, JA's Acumen My Drive). Google Drive for desktop uploads it, and the
TaskBoard artifact (https://claude.ai/artifact/2kjncsNMAkReCpUxw1saMJ) reads it every minute. JA chose on 15 Dec to sync
everything, Personal included. Delete `sync.json` to stop syncing. The phone page is read-only. If you edit
`tasks.json` directly, the phone copy updates the next time the app window is focused or saves.
| `media/` | Images and videos dropped into the app |
