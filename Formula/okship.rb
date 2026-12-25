class Okship < Formula
  desc "Agent-native SaaS launch control plane & 1-command AI SaaS CLI/MCP"
  homepage "https://okship.vyrakit.com"
  url "https://github.com/okship-hq/okship/releases/download/v0.4.1/okship-0.4.1.tgz"
  sha256 "e4f521a7b9dab127a619cab026b0fbeab53d0597420ae35b3b5a8b8a521c65d2"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/okship --version")
  end
end
