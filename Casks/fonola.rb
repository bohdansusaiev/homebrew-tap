cask "fonola" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.2.0"
  sha256 arm:   "58578d50bdb786b453f53865592bcbb806517aecb865ee7aa591581292171de3",
         intel: "dea39144768ea2bf899c29a1e154aec8b6464fda3d765e0b8ea152c378a5eeb1"

  url "https://github.com/bohdansusaiev/fonola/releases/download/v#{version}/echium-v#{version}-#{arch}.dmg"
  name "Fonola"
  desc "Native YouTube Music client"
  homepage "https://github.com/bohdansusaiev/fonola"

  depends_on macos: :sequoia

  # 0.2.0 came out before the app was renamed.
  app "Echium.app"

  # Apple hasn't notarized Fonola, so macOS would refuse to open it. The checksums above say it's the release's own.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Echium.app"], sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Echium",
    "~/Library/Containers/io.github.bohdansusaiev.echium",
    "~/Library/Containers/io.github.bohdansusaiev.echium.widgets",
  ]
end
