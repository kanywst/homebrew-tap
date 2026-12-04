# Written for v0.1.0 from its checksums file. Later releases are committed by GoReleaser.
cask "agentroi" do
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/agentroi"]
    end
  end

  version "0.1.0"

  on_macos do
    on_arm do
      sha256 "4917c498ce72e1b15f416b662548fb4be8e6baa7cd1a696f3113cc2317ce3c4b"
      url "https://github.com/kanywst/agentroi/releases/download/v#{version}/agentroi_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "9277ba95a790dd879d4293d0b5cddbd9f56bf25dcf0c4d315f6d49dc8fe9d31e"
      url "https://github.com/kanywst/agentroi/releases/download/v#{version}/agentroi_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "bded6115b80ced7712869b22ae3acd01cfbe7fae6536477f475ef4a4c56fb3ac"
      url "https://github.com/kanywst/agentroi/releases/download/v#{version}/agentroi_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "f498ff4eb509a1c939307546b07c1cfc4a616c12369efb73b6d751c3bc830595"
      url "https://github.com/kanywst/agentroi/releases/download/v#{version}/agentroi_#{version}_linux_amd64.tar.gz"
    end
  end

  name "agentroi"
  desc "Are your AI coding-agent subscriptions paying off?"
  homepage "https://github.com/kanywst/agentroi"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "agentroi"

  # No zap stanza required
end
