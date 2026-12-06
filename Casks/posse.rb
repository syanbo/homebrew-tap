cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.74"
  sha256 arm:   "9b5ec484ce0180344f403569539e321596ce00af749c1ef7206e2591d3b54e66",
         intel: "046aebb34670a7e19b9f4a005415ea045039f5eaa177a1e25e27a684f69604b2"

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
