cask "swe" do
  version "1.2.4"
  sha256 "22af2a02c6207fceb7e1f67180c24a6f5d024f79962f6f609c71445818b753b2"

  url "https://github.com/starship-terminal/swe/releases/download/v#{version}/SWE-#{version}.dmg"
  name "SWE"
  desc "Manage AI coding CLIs, their sessions, usage and rate limits"
  homepage "https://github.com/starship-terminal/swe"

  livecheck do
    url "https://github.com/starship-terminal/swe/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "SWE.app"

  uninstall launchctl: [
              "com.cwenlong.quiver.fan",
              "com.cwenlong.swe.fan",
            ],
            delete:    [
              "/Library/LaunchDaemons/com.cwenlong.quiver.fan.plist",
              "/Library/LaunchDaemons/com.cwenlong.swe.fan.plist",
              "/Library/PrivilegedHelperTools/com.cwenlong.quiver.fan",
              "/Library/PrivilegedHelperTools/com.cwenlong.swe.fan",
            ]

  zap trash: [
    "~/Library/Caches/com.cwenlong.quiver",
    "~/Library/Caches/com.cwenlong.swe",
    "~/Library/Containers/com.cwenlong.quiver.widgets",
    "~/Library/Containers/com.cwenlong.swe.widgets",
    "~/Library/HTTPStorages/com.cwenlong.quiver",
    "~/Library/HTTPStorages/com.cwenlong.swe",
    "~/Library/Preferences/com.cwenlong.quiver.plist",
    "~/Library/Preferences/com.cwenlong.swe.plist",
    "~/Library/Saved Application State/com.cwenlong.quiver.savedState",
    "~/Library/Saved Application State/com.cwenlong.swe.savedState",
    "~/Library/WebKit/com.cwenlong.quiver",
    "~/Library/WebKit/com.cwenlong.swe",
  ]
end
