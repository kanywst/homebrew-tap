# Written for v0.1.0 from its checksums file. Later releases are committed by GoReleaser.
cask "laissez" do
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/laissez"]
    end
  end

  version "0.1.0"

  on_macos do
    on_arm do
      sha256 "06abd97552f232342ab3ae8d018d1b0a7e61f8ecec352209674016d76fb8a6b5"
      url "https://github.com/dyokto/laissez/releases/download/v#{version}/laissez-#{version}-darwin-arm64.tar.gz"
    end
    on_intel do
      sha256 "55d6e767b57567ad8bf37e61ba4eceb5f50ac44aadc55150ae803e8c526a560a"
      url "https://github.com/dyokto/laissez/releases/download/v#{version}/laissez-#{version}-darwin-amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "08a2b235d55acc981fa7e9dec27283f27f6604e842b7cf533035d2c367dbd3a9"
      url "https://github.com/dyokto/laissez/releases/download/v#{version}/laissez-#{version}-linux-arm64.tar.gz"
    end
    on_intel do
      sha256 "4c3c2f3c152bc10b9302df70a40f663537b88fc2ebc26a6944f0ccbedc10877c"
      url "https://github.com/dyokto/laissez/releases/download/v#{version}/laissez-#{version}-linux-amd64.tar.gz"
    end
  end

  name "laissez"
  desc "Egress credential broker for AI agents: short-lived, scoped credentials"
  homepage "https://github.com/dyokto/laissez"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "laissez"

  zap :not_required
end
