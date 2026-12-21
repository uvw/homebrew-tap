cask "polymine" do
  version "0.5.0"

  on_arm do
    url "https://github.com/uvw/polymine/releases/download/v#{version}/Polymine_#{version}_aarch64.dmg"
    sha256 "22b00c6047d69b4b0d7dcd40498e00c5ecf002f6109b49d46f2914affb595129"
  end
  on_intel do
    url "https://github.com/uvw/polymine/releases/download/v#{version}/Polymine_#{version}_x64.dmg"
    sha256 "23cb518592f01bb94ab528d163ee73b98cc8d91dde45a93dcf0a02608683184e"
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
