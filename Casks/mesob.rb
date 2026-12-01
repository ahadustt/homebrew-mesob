# Homebrew cask for Mesob. scripts/release.sh renders dist/releases/<version>/homebrew/mesob.rb from this
# template with the real version and SHA-256 sums, and `scripts/release.sh --publish` pushes it to the tap
# github.com/ahadustt/homebrew-mesob as Casks/mesob.rb (the same repo hosts the release assets).
# Users: brew install --cask ahadustt/mesob/mesob
cask "mesob" do
  version "0.3.2"
  sha256 "0c8b70ab960343bf004a89cb475fe57587980c99391a2b8d252aaf4cc15d2c09"

  url "https://github.com/ahadustt/homebrew-mesob/releases/download/v#{version}/Mesob-#{version}-arm64.dmg"
  name "Mesob"
  desc "Run Claude Code, Codex and Antigravity agents in parallel and track every AI dollar"
  homepage "https://mesob.studio/"

  livecheck do
    url "https://github.com/ahadustt/homebrew-mesob/releases/latest/download/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Mesob.app"
  binary "#{appdir}/Mesob.app/Contents/Resources/bin/mesob"

  zap trash: [
    "~/.mesob",
    "~/Library/Application Support/Mesob",
    "~/Library/Preferences/com.rosslyn.mesob.plist",
    "~/Library/Saved Application State/com.rosslyn.mesob.savedState",
  ]
end
