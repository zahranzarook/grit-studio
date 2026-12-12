cask "gritphoto" do
  version "1.89.0"
  sha256 "REPLACE_WITH_THE_RELEASE_DMG_SHA256"

  url "https://github.com/nodemode-ai/formcompiler/releases/download/gritphoto-v#{version}/GritPhoto_#{version}_aarch64.dmg"
  name "gritphoto"
  desc "Layered image editor"
  homepage "https://github.com/nodemode-ai/gritphoto"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "GritPhoto.app"

  zap trash: [
    "~/GritPhoto",
    "~/Library/Application Support/io.grittech.gritphoto",
    "~/Library/Caches/io.grittech.gritphoto",
    "~/Library/Preferences/io.grittech.gritphoto.plist",
  ]
end
