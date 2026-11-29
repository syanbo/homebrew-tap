cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.58"
  sha256 arm:   "0b8afc731307af7ffdb397a2c6aea56da6161f41f13c4b542879ea03da0b9abf",
         intel: "3bfc1bd9771388f4225c2f7a68151ca9b785139c294c521154abf11c0c091d56"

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
