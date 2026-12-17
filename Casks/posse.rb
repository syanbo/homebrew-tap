cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.90"
  sha256 arm:   "ee9c8b151c7068e687b5cb15afbde779aaca7fe0a3285855bc9af50d7f347439",
         intel: "475a41d8c1c9fcfb54a82ed8facbf7bbcc44efbe70adab9577c0a89a0fb6f5ee"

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
