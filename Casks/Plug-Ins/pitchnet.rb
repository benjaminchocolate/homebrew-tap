cask "pitchnet" do
  version "1.0.5"
  sha256 "19ff2a9b3cae40a3f3b90fcd4240d282f12cba64b79f78f410bc619565494341"

  url "https://github.com/SessionLoops/PitchNet/releases/download/v#{version}/PitchNet_Installer.pkg"
  name "PitchNet"
  desc "Pitch editor for vocals and polyphonic audio"
  homepage "https://sessionloops.com/pitchnet"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  pkg "PitchNet_Installer.pkg"

  uninstall pkgutil: [
    "com.SessionLoops.pkg.PitchNet.AAX",
    "com.SessionLoops.pkg.PitchNet.AU",
    "com.SessionLoops.pkg.PitchNet.Core",
    "com.SessionLoops.pkg.PitchNet.VST3",
  ]

  zap trash: [
    "~/Library/Caches/com.sessionloops.pitchnet",
    "~/Library/HTTPStorages/com.sessionloops.pitchnet",
    "~/Library/Logs/PitchNet",
    "~/Library/PitchNet",
  ]
end
