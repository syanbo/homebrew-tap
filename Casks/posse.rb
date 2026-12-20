cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.95"
  sha256 arm:   "d6b882c4c05bd65eff682c3bfa55fddd37c345ef05fc62f3787a5b45b4e99c9e",
         intel: "4a2deeb6597b52332980689a04b60ca46a921b9638ed0f287efe45b77b1d763e"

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
