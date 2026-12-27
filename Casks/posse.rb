cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.4"
  sha256 arm:   "6184f085110b8a2fdeabaf20d4aba7105e9aefd0ea765b13c1ea9a554e6ff826",
         intel: "7588885a53458378693ae5c18f99a37d7b3898abe934ff466a32f8ed7846708f"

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
