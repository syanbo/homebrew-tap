cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.89"
  sha256 arm:   "ab368695b8d33df4561490f904a91c5e02a427f360b2154115f565146a4b1cbf",
         intel: "8905d2a672e8d82f2ed1d175abf6535055d9497977b17a06ab5140b752cf6900"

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
