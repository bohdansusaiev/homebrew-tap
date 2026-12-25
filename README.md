# Echium for Homebrew

[Echium](https://github.com/bohdansusaiev/echium) is a native YouTube Music app for Mac.

```sh
brew install --cask bohdansusaiev/tap/echium
```

To update it: `brew upgrade --cask echium`

Apple hasn't notarized Echium, so the cask removes macOS's download mark from it. Without that, macOS would refuse to
open it. Homebrew checks the download against the release's checksum first.
