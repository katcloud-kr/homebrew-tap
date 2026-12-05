class Kat < Formula
  desc "Command-line client for the KAT Cloud phone, SMS and AI call API"
  homepage "https://katcloud.kr/docs/api"
  url "https://registry.npmjs.org/@katcloud/cli/-/cli-0.13.0.tgz"
  sha256 "c38cb1fa2260f3583c12e2b58ee7988f1f7e89868cd061639f0fdb4f0654808f"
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
