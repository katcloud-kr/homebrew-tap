class Kat < Formula
  desc "Command-line client for the KAT Cloud phone, SMS and AI call API"
  homepage "https://katcloud.kr/docs/api"
  url "https://registry.npmjs.org/@katcloud/cli/-/cli-0.15.0.tgz"
  sha256 "39a1efd248b02f79c3405e4cc4911a3bdf6f5eb6fbcce884d6fe1700f509e481"
  license "MIT"

  depends_on "node"

  # The CLI's only dependency. Pinned here because Homebrew's npm install skips
  # registry versions newer than its minimum release age, and the CLI and SDK
  # are released together. Keep the version equal to the CLI's.
  resource "sdk" do
    url "https://registry.npmjs.org/@katcloud/sdk/-/sdk-0.15.0.tgz"
    sha256 "9d41181b0fecb19c19357cc144458eedc8183fabaf0a5a718a6385450c908369"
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
