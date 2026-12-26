cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.1"
  sha256 arm:   "3624d9eab6c726c0d2a0422765e47ca393f9eba9f2f04de7d3e9caf8194e86dc",
         intel: "29df4a34a4a2f3678b9b42236577c02f838ff216eca124a46f8a51f1808990c9"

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
