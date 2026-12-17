cask "keytos-connect" do
  version "2.1.4"                       # bump per release (matches deploy.yml input)
  sha256 "9fabd968f2980568f913986941f9497a9cb6d0b12912c2fc813bdb917be89e03"

  url "https://download.keytos.io/keytos-connect/main/Apple/KeytosConnect-#{version}.dmg"
  name "Keytos Connect"
  desc "Keytos Connect client"
  homepage "https://www.keytos.io/"

  depends_on macos: :ventura        # product_definition.plist sets min macOS 13.0

  app "Keytos Connect.app"               # CFBundleName / app bundle inside the DMG

  # Version bumps are pushed by the prod-homebrew CI job (step 5), so no livecheck is required.
  zap trash: [
    "~/Library/Application Support/com.keytos.connect",
    "~/Library/Preferences/com.keytos.connect.plist",
    "~/Library/Caches/com.keytos.connect",
    "~/Library/LaunchAgents/com.keytos.connect.background.plist",
  ]
end
