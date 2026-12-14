cask "ytm-rs" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.2"
  sha256 arm:   "239cc2e75e6fdf6a0dcac6736a2f3f8a61f5be1a5153cd31d529f1dead52db99",
         intel: "bd9ca495e1b6091572d1a745253cc1ca12df9a1d304fa71f5176fd36864ec6cb"

  url "https://github.com/grapedjuice/ytm-rs/releases/download/v#{version}/ytm-rs-setup-#{version}-macos-#{arch}.dmg"
  name "ytm-rs"
  desc "Youtube Music without the browser"
  homepage "https://grapedjuice.github.io/ytm-rs/"

  # Documentation: https://docs.brew.sh/Brew-Livecheck
  livecheck do
    url "https://github.com/grapedjuice/ytm-rs/releases"
    strategy :github_latest
    regex(/v(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :sonoma

  app "ytm-rs.app"

  zap trash: [
    "~/Library/Application Support/ytm-rs",
    "~/Library/Caches/io.github.grapedjuice.ytm-rs",
    "~/Library/HTTPStorages/io.github.grapedjuice.ytm-rs*",
    "~/Library/WebKit/io.github.grapedjuice.ytm-rs",
  ]

  caveats <<~EOS
    The dmg is **unsigned**. macOS Gatekeeper refuses the app on
    first launch with:

      "ytm-rs.app" could not be opened.
      Apple could not verify "ytm-rs.app" is free of malware...

    macOS Sequoia (15) tightened Gatekeeper: the old
    "right-click → Open" trick no longer dismisses the warning
    on its own. Two paths through:

    1. Terminal (fastest):
         xattr -dr com.apple.quarantine /Applications/ytm-rs.app

    2. System Settings → Privacy & Security:
         Try to open ytm-rs.app once. Then open System Settings,
         scroll to Privacy & Security, find the "ytm-rs.app was
         blocked..." entry, click "Open Anyway", and confirm
         with Touch ID or your password.
  EOS
end
