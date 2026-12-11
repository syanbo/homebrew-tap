cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.80"
  sha256 arm:   "0bbed518820b7f4d8e82813623236aaafed9491e961defa9f6d992d43cf82cfd",
         intel: "1155d5e58303210fa9f74e667fe36e4ce43b4236b70a6518c4e6dcf6a3be28f0"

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
