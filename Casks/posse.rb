cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.9"
  sha256 arm:   "1f8927904c8077cd9806d26b06d8bd1a2ad388a4293e04208fd38a5abc4e8c38",
         intel: "8518a735bb4ae62cfdd1390b1f26810363d538efce226f1846c39a00cdac233e"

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
