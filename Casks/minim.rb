cask "minim" do
  version "1.2.1"
  sha256 "2e4d3f374d34005ed60f5331e9eff91dbf4b5f025e30b6397207c500934211dd"

  url "https://github.com/syanbo/Minim/releases/download/v#{version}/Minim-#{version}.dmg",
      verified: "github.com/syanbo/Minim/"
  name "Minim"
  name "轻图"
  desc "Native macOS image compressor for PNG, JPG, WebP, GIF and APNG"
  homepage "https://github.com/syanbo/Minim"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "轻图.app"

  zap trash: [
    "~/Library/Preferences/io.github.syanbo.minim.plist",
    "~/Library/Saved Application State/io.github.syanbo.minim.savedState",
  ]

  caveats <<~EOS
    「轻图」是 ad-hoc 签名、未经 Apple 公证的应用。
    首次打开若提示「无法验证开发者」，请到
    「系统设置 → 隐私与安全性」点「仍要打开」。
  EOS
end
