class Kat < Formula
  desc "Command-line client for the KAT Cloud phone, SMS and AI call API"
  homepage "https://katcloud.kr/docs/api"
  url "https://registry.npmjs.org/@katcloud/cli/-/cli-0.16.0.tgz"
  sha256 "d1052d6e23a8473f93b3869cf5cd38999f582391a65e0741c72d8d4080d727bd"
  license "MIT"

  depends_on "node"

  # The CLI's only dependency. Pinned here because Homebrew's npm install skips
  # registry versions newer than its minimum release age, and the CLI and SDK
  # are released together. Keep the version equal to the CLI's.
  resource "sdk" do
    url "https://registry.npmjs.org/@katcloud/sdk/-/sdk-0.16.0.tgz"
    sha256 "ca867b9aef315ec2e22aa21236e7eaacde373b85e70833b6001e7a3b2cdbb3ad"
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
