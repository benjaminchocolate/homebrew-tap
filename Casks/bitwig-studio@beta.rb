cask "bitwig-studio@beta" do
  # Release number, then the beta number
  version "6.2,3"
  sha256 "7107695fd0210c09526c7c0d2935266b94b6b8a99f305ae91f71f31174f51cf9"

  url "https://www.bitwig.com/dl/Bitwig%20Studio/#{version.csv.first}%20Beta%20#{version.csv.second}/installer_mac"
  name "Bitwig Studio Beta"
  desc "Digital audio workstation"
  homepage "https://www.bitwig.com/"

  # Follow the nixpkgs package, which downloads from the same server
  livecheck do
    url "https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/by-name/bi/bitwig-studio-beta/package.nix"
    regex(/^\s*version\s*=\s*"v?(\d+(?:\.\d+)+)-beta(\d+)"/i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| "#{match[0]},#{match[1]}" }
    end
  end

  conflicts_with cask: "bitwig-studio"
  depends_on :macos

  app "Bitwig Studio.app"

  zap trash: [
    "~/Library/Application Support/Bitwig",
    "~/Library/Caches/Bitwig",
    "~/Library/Logs/Bitwig",
    "~/Library/Preferences/com.bitwig.studio.plist",
  ]
end
