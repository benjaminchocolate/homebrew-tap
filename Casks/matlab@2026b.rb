cask "matlab@2026b" do
  # MATLAB release, then the mpm version used to install it
  version "R2026b,2026.10"
  sha256 "6dd4796d24baefa4591b6d5d4f72b93a2b167645b7400122beca9aae13c71443"

  url "https://ssd.mathworks.com/supportfiles/downloads/mpm/#{version.csv.second}/maca64/mpm"
  name "MATLAB"
  desc "Numerical computing environment"
  homepage "https://www.mathworks.com/products/matlab.html"

  livecheck do
    skip "Release is bumped by hand"
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  # Installs to /Applications/MATLAB_<release>.app (mpm's macOS default)
  installer script: {
    executable: "#{staged_path}/mpm",
    args:       ["install", "--release=#{version.csv.first}", "--products", "MATLAB"],
  }

  # mpm is Developer ID signed but not notarized; remove once MathWorks notarizes it
  preflight_steps do
    set_permissions "mpm", "0755"
    run "/usr/bin/xattr",
        args:         ["-d", "com.apple.quarantine", "{{staged_path}}/mpm"],
        must_succeed: false
  end

  uninstall delete: "/Applications/MATLAB_#{version.csv.first}.app"

  zap launchctl: "com.mathworks.mathworksservicehost.agent",
      trash:     [
        "~/Library/Application Support/com.mathworks.matlabconnector",
        "~/Library/Application Support/MathWorks/*/crash_reports",
        "~/Library/Application Support/MathWorks/credentials",
        "~/Library/Application Support/MathWorks/dc_search",
        "~/Library/Application Support/MathWorks/ddux",
        "~/Library/Application Support/MathWorks/MATLAB/R2026b",
        "~/Library/Application Support/MathWorks/MATLABConnector",
        "~/Library/Application Support/MathWorks/mw-mutex",
        "~/Library/Application Support/MathWorks/mwEndpointRegistry",
        "~/Library/Application Support/MathWorks/mwhome",
        "~/Library/Application Support/MathWorks/mwPersistentRegistry",
        "~/Library/Application Support/MathWorks/ServiceHost",
        "~/Library/Application Support/MathWorks/user_id",
        "~/Library/LaunchAgents/com.mathworks.mathworksservicehost.agent.plist",
        "~/Library/Preferences/com.mathworks.matlab.plist",
      ],
      rmdir:     "~/Library/Application Support/MathWorks"

  caveats do
    depends_on_java "11"
    <<~EOS
      Sign in with your MathWorks account on first launch to activate.

      ~/Documents/MATLAB (your scripts) is intentionally NOT removed by --zap.
    EOS
  end
end
