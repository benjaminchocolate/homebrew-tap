cask "zl-limiter" do
  version "0.1.0"
  sha256 "0cb4530042b91ca90ebe8d8a0c07e8890e7cba0fc75f3ee5e5ef328782a8753f"

  url "https://github.com/ZL-Audio/ZLLimiter/releases/download/#{version}/ZL.Limiter-#{version}-macOS-arm64.dmg"
  name "ZL Limiter"
  desc "Limiter plugin"
  homepage "https://zl-audio.github.io/plugins/zllimiter/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  pkg "ZL Limiter-#{version}-macOS-arm64.pkg"

  uninstall pkgutil: [
    "com.zlaudio.plugins.ZLLimiter.au.pkg",
    "com.zlaudio.plugins.ZLLimiter.vst3.pkg",
  ]

  zap trash: "~/Library/ZL Audio/ZL Limiter",
      rmdir: "~/Library/ZL Audio"
end
