cask "connaio" do
  version "2.5.11"
  sha256 "60d63c39df34ce4fa7ff23f24bbedf934df71c91482e3ebedb06281cffef761c"

  url "https://github.com/ryanzhangtianran/Connaio/releases/download/v#{version}/Connaio-#{version}-macos-arm64.dmg"
  name "Connaio"
  desc "Proxy client based on mihomo, with rules, VPN and reverse tunnels"
  homepage "https://github.com/ryanzhangtianran/Connaio"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Connaio.app"

  uninstall launchctl: "com.ryanzhangtianran.connaio.core",
            quit:      "com.ryanzhangtianran.connaio"

  zap trash: [
    "~/Library/Application Support/Connaio",
    "~/Library/Caches/com.ryanzhangtianran.connaio",
    "~/Library/Preferences/com.ryanzhangtianran.connaio.plist",
    "~/Library/WebKit/com.ryanzhangtianran.connaio",
  ]

  caveats <<~CAVEATS
    Connaio is not notarized. If macOS blocks the first launch, do not move it
    to the Trash: open System Settings > Privacy & Security and click Open Anyway.
  CAVEATS
end
