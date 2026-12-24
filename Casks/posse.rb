cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.99"
  sha256 arm:   "2be5d221ede70d0d0acfd04dc0acde1135f08401e01d058e44972c86402003cd",
         intel: "0b1cc4acf27642c98715a12cd3035692ff48f9d97dfc05889563a55da9ed3c67"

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
