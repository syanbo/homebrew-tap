cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.13"
  sha256 arm:   "d1caf75cefcff253baebe2823b976bcd134c7b48e0705319f14bf43fbafe5586",
         intel: "fab9a2bd2b99ebd9de384d9f625f1168eed50819c2c99e546d08f1e9138a6b91"

  url "https://posse.shaoyan.uk/Posse-#{version}-#{arch}.dmg"
  name "Posse"
  desc "Native terminal manager for AI coding agents"
  homepage "https://github.com/syanbo/posse"

  livecheck do
    url "https://posse.shaoyan.uk/update-darwin-#{arch}.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Posse.app"
  binary "#{appdir}/Posse.app/Contents/MacOS/Posse", target: "posse"

  zap trash: [
    "~/.posse",
    "~/Library/Application Support/Posse",
    "~/Library/Caches/com.dengbo.posse",
    "~/Library/Preferences/com.dengbo.posse.plist",
  ]
end
