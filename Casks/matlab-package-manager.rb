cask "matlab-package-manager" do
  version "2026.10"
  sha256 "6dd4796d24baefa4591b6d5d4f72b93a2b167645b7400122beca9aae13c71443"

  url "https://ssd.mathworks.com/supportfiles/downloads/mpm/#{version}/maca64/mpm"
  name "MATLAB Package Manager"
  desc "Command-line installer for MATLAB and other MathWorks products"
  homepage "https://www.mathworks.com/products/mpm.html"

  livecheck do
    url "https://www.mathworks.com/mpm/maca64/mpm"
    regex(%r{/mpm/(\d+(?:\.\d+)+)/maca64/mpm}i)
    strategy :header_match
  end

  depends_on arch: :arm64
  depends_on :macos

  binary "mpm", target: "matlab-package-manager"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-d", "com.apple.quarantine", "{{staged_path}}/mpm"],
        must_succeed: false
  end

  zap :not_required
end
