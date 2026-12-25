cask "vital" do
  version "1.5.5"
  sha256 "d7bd3079cacd0a5590aa3ae8c2b3d959a5eb02e1343b820267f58c555fe0aa34"

  url "https://builds.vital.audio/VitalAudio/vital/#{version.dots_to_underscores}/VitalInstaller.pkg"
  name "Vital"
  desc "Spectral warping wavetable synthesiser"
  homepage "https://vital.audio/"

  # Vital publishes no current version number, so follow the nixpkgs package,
  # which downloads from the same server
  livecheck do
    url "https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/by-name/vi/vital/package.nix"
    regex(/^\s*version\s*=\s*"v?(\d+(?:\.\d+)+)"/i)
  end

  depends_on :macos

  pkg "VitalInstaller.pkg"

  uninstall pkgutil: "audio.vital.synth"

  zap trash: [
    "~/Library/Application Support/vital",
    "~/Library/Caches/Vital",
  ]

  caveats <<~EOS
    ~/Music/Vital (your presets) is intentionally NOT removed by --zap.
  EOS
end
