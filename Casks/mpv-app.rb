cask "mpv-app" do
  version "0.42.0"
  sha256 "87c7af5d908eb85217899b57d9a24cc9f5316daa93bb6b4a494a34cea25330b7"

  url "https://github.com/mpv-player/mpv/releases/download/v#{version}/mpv-v#{version}-macos-27-arm.zip"
  name "mpv"
  desc "Free and open-source media player"
  homepage "https://mpv.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :golden_gate

  app "mpv.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/mpv.app"]
  end

  zap :not_required
end
