# Written for v0.1.0 from its checksums file. Later releases are committed by GoReleaser.
cask "saysno" do
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/saysno"]
    end
  end

  version "0.1.0"

  on_macos do
    on_arm do
      sha256 "7327203b22835a9fec14637a74494bc4dc2bcec71075fbfc7b5fc27c4b3bb007"
      url "https://github.com/dyokto/saysno/releases/download/v#{version}/saysno-#{version}-darwin-arm64.tar.gz"
    end
    on_intel do
      sha256 "d83689f80a2fb63ed7f65100256cb4c0be7de52597e6b652f6a0ad5726b72dd8"
      url "https://github.com/dyokto/saysno/releases/download/v#{version}/saysno-#{version}-darwin-amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "bc5ff9182e6d5fa8582517328ca747e0533f023f4e5d6cd3f4b36dfd663176a8"
      url "https://github.com/dyokto/saysno/releases/download/v#{version}/saysno-#{version}-linux-arm64.tar.gz"
    end
    on_intel do
      sha256 "4c73e464adbf8e31069f0918acfb9206d8b8775ca4c97c87db0029cf81d67bd8"
      url "https://github.com/dyokto/saysno/releases/download/v#{version}/saysno-#{version}-linux-amd64.tar.gz"
    end
  end

  name "saysno"
  desc "Explains why AWS or Entra refused a federated OIDC token, check by check"
  homepage "https://github.com/dyokto/saysno"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "saysno"

  zap :not_required
end
