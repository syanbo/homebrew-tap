cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.81"
  sha256 arm:   "ba71537ddd23d2c65a6587feb818e77f48caf96849858de9ad8f7a0a512d9006",
         intel: "14b1e366416b5ff64b8cc778fc698d6b5dc636f99359069f6093c8bf9bee7a3a"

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
