class Kat < Formula
  desc "Command-line client for the KAT Cloud phone, SMS and AI call API"
  homepage "https://katcloud.kr/docs/api"
  url "https://registry.npmjs.org/@katcloud/cli/-/cli-0.14.0.tgz"
  sha256 "aea970aade50e02ee5062b174f357896193c7cc12bd9587b85ea0b0016ef325f"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "KAT Cloud CLI", shell_output("#{bin}/kat --help")
  end
end
