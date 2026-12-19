cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.93"
  sha256 arm:   "76b3474aa8afe88f1c6d766c2240c342a9ded89ac296365e056c8f634c8efee6",
         intel: "4aef1fb66c93d9e99c3273de0a6191abdfaf9f4474af670b5c5428a636eec14e"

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
