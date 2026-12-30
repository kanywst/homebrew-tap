# typed: false
# frozen_string_literal: true

# Written for v0.14.1 from its checksums.txt.
# Later releases are committed by the dyokto/opa-authzen-plugin release pipeline.
class OpaAuthzenPlugin < Formula
  desc "OPA extended with the OpenID AuthZEN Authorization API 1.0"
  homepage "https://github.com/dyokto/opa-authzen-plugin"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dyokto/opa-authzen-plugin/releases/download/v0.14.1/opa_authzen_darwin_arm64"
      sha256 "975c4d69fb3e01c5bd01692b5ee6de4403da8f8173ac43d1b3e0f279b75d560f"
    end
    on_intel do
      url "https://github.com/dyokto/opa-authzen-plugin/releases/download/v0.14.1/opa_authzen_darwin_amd64"
      sha256 "6d720e0d55f1c9777bb6d3b06193efd09efeaa1ad59f2cea8b3e705979223324"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dyokto/opa-authzen-plugin/releases/download/v0.14.1/opa_authzen_linux_arm64"
      sha256 "69a6f74b3abf508c215bde9351892b3b6d3cdc5efb7e88bc774acaa3f728e930"
    end
    on_intel do
      url "https://github.com/dyokto/opa-authzen-plugin/releases/download/v0.14.1/opa_authzen_linux_amd64"
      sha256 "7c0d09f3dfd5f72f81bda951fc5867563617a6034806f963779d859b82abc6bf"
    end
  end

  def install
    bin.install Dir["opa_authzen_*"].first => "opa-authzen-plugin"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/opa-authzen-plugin version")
  end
end
