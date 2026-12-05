cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.69"
  sha256 arm:   "308464f707be7ee71817f51f0cf27570a81954df053c38474f1604e2b03d81b1",
         intel: "c4071b2c9b286aa9a3eca065b822783ea556f3acb8b8d97c842d6c79a08f1c16"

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
