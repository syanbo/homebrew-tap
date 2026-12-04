cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.67"
  sha256 arm:   "025d3644108ed8cfdcb191c191d63cbed0832bd5337bd18c58cd7da266ee2048",
         intel: "cf8ac7a99ecfbca9df7a11cee27187e157e23b2b9fac7529beb1c442c9523af0"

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
