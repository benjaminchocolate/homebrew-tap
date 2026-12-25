cask "ildaeil" do
  version "1.3"
  sha256 "5b1424202d5b583772809712a090f7971b30d09ca36b6b5124a3f948fc920535"

  url "https://github.com/DISTRHO/Ildaeil/releases/download/v#{version}/Ildaeil-macOS-universal-v#{version}.zip"
  name "Ildaeil"
  desc "Mini plugin host that works as a plugin"
  homepage "https://github.com/DISTRHO/Ildaeil"

  depends_on :macos

  app "bin/Ildaeil.app"
  pkg "Ildaeil-macOS.pkg"

  # Upstream's zip drops the executable permission from the app's programs
  preflight_steps do
    set_permissions "bin/Ildaeil.app/Contents/MacOS", "0755"
  end

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Ildaeil.app"]
  end

  uninstall pkgutil: [
    "studio.kx.distrho.plugins.Ildaeil.clapbundles",
    "studio.kx.distrho.plugins.Ildaeil.lv2bundles",
    "studio.kx.distrho.plugins.Ildaeil.vst2bundles",
    "studio.kx.distrho.plugins.Ildaeil.vst3bundles",
  ]

  zap trash: "~/Documents/Ildaeil"
end
