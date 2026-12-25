cask "fonola" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.3.0"
  sha256 arm:   "8d7137359afa6327e0739e15d89be984e956398939581666a2b0b7e37c258ff7",
         intel: "5f7d241f322d5b3b8fb961bb0317b76623d359e3aef1a875f9ab7dc0ebf200cc"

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
