cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.70"
  sha256 arm:   "138e0420664824cfa10b92d1bfe43d08c43f3e3fdd80671afbbb14bd2b8acda3",
         intel: "c8aaf88064b07470d5b79f034208df1d16b8b089695f1d18481ea281b41fb798"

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
