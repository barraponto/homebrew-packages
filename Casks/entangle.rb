cask "entangle" do
  version "0.2.1"
  sha256 "b22d165d280526e87e374f018624b878f29ba9db1ad8c9ddd215498ee3266919"

  url "https://github.com/gabrieldonadel/entangle/releases/download/v#{version}-desktop/entangle-#{version}.dmg"
  name "entangle"
  desc "Remote mouse to control desktop from phone"
  homepage "https://entangle.donadel.dev/"

  livecheck do
    url "https://github.com/gabrieldonadel/entangle/releases"
    strategy :github_latest
    regex(/v(\d+(?:\.\d+)+)-desktop/i)
  end

  depends_on macos: :sonoma

  app "entangle.app"

  zap trash: [
    "~/Library/Application Support/CrashReporter/entangle_*.plist",
    "~/Library/Caches/com.gabrieldonadel.entangle",
    "~/Library/HTTPStorages/com.gabrieldonadel.entangle",
    "~/Library/Logs/DiagnosticReports/entangle-*.ips",
    "~/Library/Preferences/com.gabrieldonadel.entangle.plist",
  ]
end
