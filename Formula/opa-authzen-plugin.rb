# typed: false
# frozen_string_literal: true

# Written for v0.13.0 from its checksums.txt.
# Later releases are committed by the dyokto/opa-authzen-plugin release pipeline.
class OpaAuthzenPlugin < Formula
  desc "OPA extended with the OpenID AuthZEN Authorization API 1.0"
  homepage "https://github.com/dyokto/opa-authzen-plugin"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dyokto/opa-authzen-plugin/releases/download/v0.13.0/opa_authzen_darwin_arm64"
      sha256 "e60d4f08d860294be820aae3c8858f50a695355cf0591909ac812c443ed80793"
    end
    on_intel do
      url "https://github.com/dyokto/opa-authzen-plugin/releases/download/v0.13.0/opa_authzen_darwin_amd64"
      sha256 "b0346bff53e9be3265b7898ae18a8c7f21ea3c2b3add94d7c950ff8108cc8bf9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dyokto/opa-authzen-plugin/releases/download/v0.13.0/opa_authzen_linux_arm64"
      sha256 "91ea175d368733385115cc1577246c459503085c3343450f72e4796913229914"
    end
    on_intel do
      url "https://github.com/dyokto/opa-authzen-plugin/releases/download/v0.13.0/opa_authzen_linux_amd64"
      sha256 "4449b265c63c714746841711670c6aa7f56fa0369e1e57401fb5f48a3538955b"
    end
  end

  def install
    bin.install Dir["opa_authzen_*"].first => "opa-authzen-plugin"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/opa-authzen-plugin version")
  end
end
