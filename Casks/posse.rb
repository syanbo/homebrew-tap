cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.64"
  sha256 arm:   "85a6995e555146677e00ff293df5e8d926451bdb1ce88ba4f89986d4ad7cea30",
         intel: "94865313a9c0c37771dd96508170cbd98728f197783772930002fa05c2d8a07b"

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
