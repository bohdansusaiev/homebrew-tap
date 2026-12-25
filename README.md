# Fonola for Homebrew

[Fonola](https://github.com/bohdansusaiev/fonola) is a native YouTube Music app for Mac.

```sh
brew install --cask bohdansusaiev/tap/fonola
```

To update it: `brew upgrade --cask fonola`

Apple hasn't notarized Fonola, so the cask removes macOS's download mark from it. Without that, macOS would refuse to
open it. Homebrew checks the download against the release's checksum first.
