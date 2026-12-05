class Kat < Formula
  desc "Command-line client for the KAT Cloud phone, SMS and AI call API"
  homepage "https://katcloud.kr/docs/api"
  url "https://registry.npmjs.org/@katcloud/cli/-/cli-0.14.0.tgz"
  sha256 "aea970aade50e02ee5062b174f357896193c7cc12bd9587b85ea0b0016ef325f"
  license "MIT"

  depends_on "node"

  # The CLI's only dependency. Pinned here because Homebrew's npm install skips
  # registry versions newer than its minimum release age, and the CLI and SDK
  # are released together. Keep the version equal to the CLI's.
  resource "sdk" do
    url "https://registry.npmjs.org/@katcloud/sdk/-/sdk-0.14.0.tgz"
    sha256 "b230d859a7c4d162d4a17af8a1a467aca44cd05e0d74cad7f5502043f00b8fcf"
  end

  def install
    resource("sdk").stage(buildpath/"vendor/sdk")
    inreplace "package.json", /"@katcloud\/sdk":\s*"[^"]+"/, "\"@katcloud/sdk\": \"file:#{buildpath}/vendor/sdk\""
    # --install-links copies the local SDK in; a symlink would point into the deleted build directory
    system "npm", "install", *std_npm_args, "--install-links"
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "KAT Cloud CLI", shell_output("#{bin}/kat --help")
  end
end
