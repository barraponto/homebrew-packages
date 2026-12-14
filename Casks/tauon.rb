cask "tauon" do
  version "15.1.1"
  sha256 "4716be462b6036fb147a9daa17f66202d1cf067e4220573b37cbc55a466493b7"

  url "https://github.com/Taiko2k/Tauon/releases/download/v#{version}/Tauon.dmg"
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
