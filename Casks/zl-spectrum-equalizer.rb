cask "zl-spectrum-equalizer" do
  version "0.1.2"
  sha256 "bbb1be4f72fda6242a0eb6225291eab2c2204d4286aa2891f1ecc3c1a3c6dca7"

  url "https://github.com/ZL-Audio/ZLSpectrumEqualizer/releases/download/#{version}/ZL.Spectrum.Equalizer-#{version}-macOS-arm64.dmg"
  name "ZL Spectrum Equalizer"
  desc "Spectrum equaliser plugin"
  homepage "https://zl-audio.github.io/plugins/zlspeceq/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  pkg "ZL Spectrum Equalizer-#{version}-macOS-arm64.pkg"

  uninstall pkgutil: [
    "com.zlaudio.plugins.ZLSpectrumEqualizer.au.pkg",
    "com.zlaudio.plugins.ZLSpectrumEqualizer.vst3.pkg",
  ]

  zap trash: [
        "~/Library/Audio/Presets/ZL/ZL Spectrum Equalizer",
        "~/Library/ZL Audio/ZL Spectrum Equalizer",
      ],
      rmdir: [
        "~/Library/Audio/Presets/ZL",
        "~/Library/ZL Audio",
      ]
end
