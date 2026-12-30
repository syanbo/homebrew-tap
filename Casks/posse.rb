cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.8"
  sha256 arm:   "2715494442d6211822f00134be3f9941b46e150691ac9d3ac0cc6c4f2efc34cf",
         intel: "4ef1619828dcdb065f38edb8ac23d4a4ff44eb5f4f885734bf8cbbd86f1fa997"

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
