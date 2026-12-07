class Kvitbit < Formula
  desc "Command-line client for the Kvitbit invoicing API"
  homepage "https://kvitbit.com/cli"
  url "https://registry.npmjs.org/@kvitbit/cli/-/cli-0.1.0.tgz"
  sha256 "b4d8bc86dad1a2f6a0150d2d58497e5d39ea6c88c5267e66082bac01fd099034"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kvitbit --version")
  end
end
