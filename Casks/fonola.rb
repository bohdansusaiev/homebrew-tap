cask "fonola" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.0.0"
  sha256 arm:   "65ca0804ef39e09a7a72f65fb7ea0f3ce91426eebbcf31d44a2a9fc404abcfa8",
         intel: "ce72538a4e2d45370b20fe05b714cc2a4545b99dbf5375cc886021b9fcfbb131"

  url "https://github.com/bohdansusaiev/fonola/releases/download/v#{version}/fonola-v#{version}-#{arch}.dmg"
  name "Fonola"
  desc "Native YouTube Music client"
  homepage "https://github.com/bohdansusaiev/fonola"

  auto_updates true
  depends_on macos: :sequoia

  app "Fonola.app"

  # Apple hasn't notarized Fonola, so macOS would refuse to open it. The checksums above say it's the release's own.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Fonola.app"], sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Echium",
    "~/Library/Containers/io.github.bohdansusaiev.echium",
    "~/Library/Containers/io.github.bohdansusaiev.echium.widgets",
  ]
end
