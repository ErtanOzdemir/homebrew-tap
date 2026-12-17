class Sshaft < Formula
  desc "Simple SSH companion built on OpenSSH and ~/.ssh/config"
  homepage "https://github.com/ErtanOzdemir/sshaft"
  url "https://github.com/ErtanOzdemir/sshaft/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "78d818206dfba7a98b76cdbf0d0f9f7f6107f9a2ad8aaff63f9b5d3286a1c39c"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}")
  end

  test do
    assert_match "sshaft #{version}", shell_output("#{bin}/sshaft version")
  end
end
