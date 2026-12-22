cask "macstats" do
  version "1.0.2"
  sha256 "890b3c1833455cc146dd92b54c3ebe3922aca30b509dae09bece7209bdc64489"

  url "https://github.com/ryanzhangtianran/MacStats/releases/download/v#{version}/MacStats-#{version}-macos-arm64.dmg"
  name "MacStats"
  desc "Menu bar system monitor with fan control and keep-awake"
  homepage "https://github.com/ryanzhangtianran/MacStats"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MacStats.app"

  uninstall quit:   "com.ryanzhangtianran.macstats",
            delete: "/Library/PrivilegedHelperTools/local.macstats.fan"

  zap trash: "~/Library/Preferences/com.ryanzhangtianran.macstats.plist"

  caveats <<~CAVEATS
    MacStats is not notarized. If macOS blocks the first launch, do not move it
    to the Trash: open System Settings > Privacy & Security and click Open Anyway.
  CAVEATS
end
