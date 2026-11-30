cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.60"
  sha256 arm:   "607f51040e04596747988207ce2743e894ccafc1fc74905e66bae8809c92d06b",
         intel: "ca5c6e71aaf222f6a109e0389be3e06f849e15400eb05e1dc5b589c8dca513ed"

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
