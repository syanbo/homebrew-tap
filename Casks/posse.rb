cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.77"
  sha256 arm:   "2d0a06b7a19cee3bbc26c297389348520a6ad3a728f16fbb126bd133cc3be417",
         intel: "0adf6d1b63c5657b4da9a91031352a237d5a1d986ea6e3ac7240578a75cb18a1"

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
