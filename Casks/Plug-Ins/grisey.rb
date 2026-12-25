cask "grisey" do
  version "2.0.0-beta.1"
  sha256 "e132ddad9696dc47f3b377f9bc50644b838925977d8ae5da56d010a9c86c63dc"

  url "https://github.com/ZhiyuAlexZhang/Grisey/releases/download/v#{version}/Grisey-v#{version}-macOS.zip"
  name "Grisey"
  desc "Audio metering plugin for mixing and mastering"
  homepage "https://github.com/ZhiyuAlexZhang/Grisey"

  livecheck do
    url :url
    regex(/^v?(\d+(?:[.-]\w+)+)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Grisey v#{version}/Grisey.app"
  audio_unit_plugin "Grisey v#{version}/Grisey.component"
  vst3_plugin "Grisey v#{version}/Grisey.vst3"
  artifact "Grisey v#{version}/Grisey.clap", target: "~/Library/Audio/Plug-Ins/CLAP/Grisey.clap"

  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: [
    "~/Library/Application Support/Grisey.settings",
    "~/Library/Preferences/com.Yulania.Grisey.plist",
  ]
end
