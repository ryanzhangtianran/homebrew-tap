cask "connaio" do
  version "2.5.10"
  sha256 "017416ca5dc5d25d21ada2c3cece5cd27cd83f48a2460b2dd848921497e42b0a"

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
