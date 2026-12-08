cask "tauon" do
  version "15.0.0"
  sha256 "54fed6ebe8654a0fd81d75306c84e71eb9fb56db0f2e83c47c9f476d56fc4e4a"

  url "https://github.com/Taiko2k/Tauon/releases/download/v#{version}/Tauon-signed.dmg"
  name "tauon"
  desc "Music player from another galaxy"
  homepage "https://tauonmusicbox.rocks/"

  # Documentation: https://docs.brew.sh/Brew-Livecheck
  livecheck do
    url "https://github.com/Taiko2k/Tauon/releases"
    strategy :github_latest
    regex(/v(\d+(?:\.\d+)+)/i)
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Tauon.app"

  zap trash: [
    "~/.cache/TauonMusicBox",
    "~/.local/share/TauonMusicBox",
  ]
end
