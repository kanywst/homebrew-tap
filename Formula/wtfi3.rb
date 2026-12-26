class Wtfi3 < Formula
  desc "Visualize who talks to whom on a WiFi network you administer"
  homepage "https://github.com/kanywst/wtfi3"
  url "https://github.com/kanywst/wtfi3/archive/refs/tags/v0.11.0.tar.gz"
  sha256 "b5fe1378802c3a4091a880b1b7d7d1ed679e6417643913b0a779be579069cdf9"
  license "MIT"
  head "https://github.com/kanywst/wtfi3.git", branch: "main"

  # wtfi3 is archived; v0.11.0 is its last release.
  deprecate! date: "2026-12-27", because: :repo_archived

  depends_on "go" => :build
  on_linux do
    depends_on "libpcap"
  end

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}"), "./cmd/wtfi3"
  end

  def caveats
    <<~EOS
      Live capture needs root:
        sudo wtfi3 -i en0
      Offline replay needs no root:
        wtfi3 -r capture.pcap
      Then open http://localhost:8080
    EOS
  end

  test do
    assert_match "wtfi3 #{version}", shell_output("#{bin}/wtfi3 -version")
  end
end
