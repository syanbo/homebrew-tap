cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.7"
  sha256 arm:   "b53be7a99f8559cbea8dceb3057c794b9852880da0cdf3ff507c5458e890976a",
         intel: "53aa6de50f26ee52750b603a2a38b3c34d733a16a2ee0fae74b5f5cb5f0c0976"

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
