cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.86"
  sha256 arm:   "ee9e82a3a2ad2e66aeeb2f1c6ef5349a429a8c77172b2e44aee1c1502f7c8696",
         intel: "8131219447b03d5f816b272525418600d58e35e529d644175976509ad94d10d2"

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
