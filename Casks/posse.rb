cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.61"
  sha256 arm:   "f7b43d8469a0874e9079c2a9a75d1119e5a4fe77a256ffef31098db5b5fec796",
         intel: "adf5a08c42658614c59bf3aa79cfb4721c6b8aa738898c5b807fddc79b14face"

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
