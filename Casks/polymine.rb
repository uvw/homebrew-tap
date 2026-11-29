cask "polymine" do
  version "0.3.0"

  on_arm do
    url "https://github.com/uvw/polymine/releases/download/v#{version}/Polymine_#{version}_aarch64.dmg"
    sha256 "b81b4abbc5a0d361efd81c9556fdaf1f0560411d52e553010ea282a82dbf41d8"
  end
  on_intel do
    url "https://github.com/uvw/polymine/releases/download/v#{version}/Polymine_#{version}_x64.dmg"
    sha256 "a6a9fcc76f7b600dcaf83e64959375749782da25b62dc52767704258db05d305"
  end

  name "Polymine"
  desc "Minesweeper on hexagons, kites, and other tilings, with an assistant"
  homepage "https://github.com/uvw/polymine"

  # The app installs its own updates, so brew upgrade skips it unless --greedy.
  auto_updates true

  app "Polymine.app"
  binary "#{appdir}/Polymine.app/Contents/MacOS/polymine-cli"

  zap trash: [
    "~/Library/Application Support/Polymine",
    "~/Library/Application Support/dev.uvw.polymine",
    "~/Library/Logs/dev.uvw.polymine",
  ]

  caveats <<~CAVEATS
    Polymine isn't signed or notarized yet, so macOS blocks its first launch.
    Open it once, then go to System Settings > Privacy & Security and click
    Open Anyway. Or run:
      xattr -dr com.apple.quarantine "#{appdir}/Polymine.app"
  CAVEATS
end
