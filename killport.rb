class Killport < Formula
  desc "Kill a process listening on a specific port"
  homepage "https://github.com/Hyeong-soo/killport"
  url "https://github.com/Hyeong-soo/killport/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "02a011da09f9506b494733cb0c4337d2b3504e60e690fddcfe1910e812dffc8e"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "Usage: killport <port>", shell_output("#{bin}/killport 2>&1", 1)
  end
end
