# URL Prefix

A Chrome extension (Manifest V3) that reloads the current page with a configurable text inserted right after the protocol.

With the prefix `proxy.`, clicking the toolbar button turns

```
https://example.com/page
```

into

```
https://proxy.example.com/page
```

## Behavior

- Only `http://` and `https://` pages are changed. Other pages (such as `chrome://` or `file://`) are left alone.
- If the URL already starts with the prefix after the protocol, nothing happens, so clicking twice does not add it twice.
- If no prefix is configured yet, clicking the button opens the settings page.

The prefix is stored with `chrome.storage.sync`, so it follows the user's Chrome profile across devices. The extension requests only the `activeTab` and `storage` permissions.

## Installation (development)

1. Open `chrome://extensions` and turn on **Developer mode**.
2. Click **Load unpacked** and select this `url-prefix` folder.
3. Right-click the extension icon, choose **Options**, enter the prefix and save.

## Building a release

```powershell
.\build.ps1
```

This reads the version from `manifest.json` and writes `dist\url-prefix-<version>.zip` for upload to the Chrome Web Store. Raise `version` in `manifest.json` before each new upload. The `dist` folder is not tracked in git.

## Regenerating assets

Both scripts are Windows-only (PowerShell).

| Script | Output |
| --- | --- |
| `tools\make-icons.ps1` | Toolbar and store icons in `icons\` (16, 32, 48, 128 px), drawn with System.Drawing |
| `tools\make-store-images.ps1` | Store screenshot (1280x800) and promo tile (440x280) in `store\`, rendered from `tools\store\*.html` with headless Chrome |

`make-store-images.ps1` expects Chrome at `%ProgramFiles%\Google\Chrome\Application\chrome.exe`.

## Project layout

```
background.js   Service worker: handles the toolbar click and rewrites the URL
options.html    Settings page (German UI)
options.js      Loads and saves the prefix
manifest.json   Extension manifest
icons/          Extension icons
store/          Chrome Web Store images
tools/          Asset generation scripts and the HTML sources for store images
build.ps1       Packages the extension into dist/
```
