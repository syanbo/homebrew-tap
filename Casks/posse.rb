cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.72"
  sha256 arm:   "c97e073cad9890d5bb2d344307d0564b1cca0dbeacc7181849ba353da099da97",
         intel: "37ecde2f077ec555193aea2eda1bf496fa81948884241b7ab5b2955584ce8cc7"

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
