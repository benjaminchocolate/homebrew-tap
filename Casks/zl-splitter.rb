cask "zl-splitter" do
  version "0.4.0"
  sha256 "4aad01333a37087fd910ecbbce0cc31b57d83005dfa552bead7afc8e730c9e72"

  url "https://github.com/ZL-Audio/ZLSplitter/releases/download/#{version}/ZL.Splitter-#{version}-macOS-arm64.dmg"
  name "ZL Splitter"
  desc "Signal splitter plugin"
  homepage "https://zl-audio.github.io/plugins/zlsplitter/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  pkg "ZL Splitter-#{version}-macOS-arm64.pkg"

  uninstall pkgutil: [
    "com.zlaudio.plugins.ZLSplitter.au.pkg",
    "com.zlaudio.plugins.ZLSplitter.vst3.pkg",
  ]

  zap trash: [
        "~/Library/Audio/Presets/ZL/ZL Splitter",
        "~/Library/ZL Audio/ZL Splitter",
      ],
      rmdir: [
        "~/Library/Audio/Presets/ZL",
        "~/Library/ZL Audio",
      ]
end
