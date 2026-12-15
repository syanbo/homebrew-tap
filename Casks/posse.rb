cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.87"
  sha256 arm:   "0cb62bac027a33149343648156abe80e2842369826713ff1108a7da4b1f7963c",
         intel: "101cede228c4cdd68f6f88adadf3797a9e6f1437d759be7c418f86f1b3369dd9"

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
