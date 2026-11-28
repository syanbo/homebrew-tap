cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.57"
  sha256 arm:   "9c7f11f6fb2f37072bfe724283defb4f6ed1f075715e4b15a5b217f2a8568ddc",
         intel: "3e4e3fd2d93b7e2671f43ee3f39bc65286ada1e530bb656556b39236d64b04f6"

  url "https://posse.shaoyan.uk/Posse-#{version}-#{arch}.dmg",
      verified: "posse.shaoyan.uk/"
  name "Posse"
  desc "Native macOS terminal manager for AI coding agents"
  homepage "https://github.com/syanbo/posse"

  livecheck do
    url "https://posse.shaoyan.uk/update-darwin-#{arch}.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Posse.app"
  binary "#{appdir}/Posse.app/Contents/MacOS/Posse", target: "posse"

  zap trash: [
    "~/.posse",
    "~/Library/Application Support/Posse",
    "~/Library/Caches/com.dengbo.posse",
    "~/Library/Preferences/com.dengbo.posse.plist",
  ]
end
