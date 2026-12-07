cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.75"
  sha256 arm:   "b86c5d52f4df036cd97df959772a75df137636a8deb8a7887fea43a3a6c39380",
         intel: "cec51fe6bb0913addacc15c4dc9e38b7f0b649016b3bcc3b336fd9575880a772"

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
