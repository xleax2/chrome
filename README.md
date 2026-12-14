# Chrome extensions

A collection of Chrome extensions. Each extension lives in its own folder with its own README, build script and assets.

## Extensions

| Extension | Description |
| --- | --- |
| [URL Prefix](url-prefix/) | Reloads the current page with a configurable text inserted right after the protocol, e.g. `https://example.com` to `https://proxy.example.com`. |

## Working with an extension

To try an extension, open `chrome://extensions`, turn on **Developer mode**, click **Load unpacked** and select the extension's folder. Build and release steps are described in each extension's README.

## Adding an extension

Create a new top-level folder named after the extension (lowercase, hyphenated) containing at least `manifest.json` and a `README.md`, and add a row to the table above. Build output goes into the extension's `dist/` folder, which is not tracked in git.
