cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.83"
  sha256 arm:   "5fba7190538f646100354ab84bde96bfd5589642a87c17e08b1829523888a268",
         intel: "5bbab101813073f67c42ec2f3cd142f063d1cfda631789c2c257359c4c5cc1b8"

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
