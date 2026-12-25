cask "zl-compressor" do
  version "0.6.1"
  sha256 "7a38ed5a54aea2300ee430decbd261d5c6539573ff6e7d56071bc49ce3d6df0d"

  url "https://github.com/ZL-Audio/ZLCompressor/releases/download/#{version}/ZL.Compressor-#{version}-macOS-arm64.dmg"
  name "ZL Compressor"
  desc "Compressor plugin"
  homepage "https://zl-audio.github.io/plugins/zlcompressor/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  pkg "ZL Compressor-#{version}-macOS-arm64.pkg"

  uninstall pkgutil: [
    "com.zlaudio.plugins.ZLCompressor.aax.pkg",
    "com.zlaudio.plugins.ZLCompressor.au.pkg",
    "com.zlaudio.plugins.ZLCompressor.standalone.pkg",
    "com.zlaudio.plugins.ZLCompressor.vst3.pkg",
  ]

  zap trash: [
        "~/Library/Application Support/ZL Compressor.settings",
        "~/Library/Audio/Presets/ZL/ZL Compressor",
        "~/Library/ZL Audio/ZL Compressor",
      ],
      rmdir: [
        "~/Library/Audio/Presets/ZL",
        "~/Library/ZL Audio",
      ]
end
