cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.91"
  sha256 arm:   "9535eaf2291b6d5f8ae5a0ef81d11f5f6b31c08de12d8b894595727ba156f221",
         intel: "845dd769a7eeba1fc3743bb77cd19e395546eeef46e0834d94af1de947cc6f9d"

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
