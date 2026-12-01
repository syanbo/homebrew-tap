cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.62"
  sha256 arm:   "5aad07467c4caca8c5a36fbdf9fb12d5f7ab08142462a6a23f5acd748f75e534",
         intel: "be935c8bf835586e94efafa1f7ec91004d893c95c82440a0bcce7d8e6a5e655e"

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
