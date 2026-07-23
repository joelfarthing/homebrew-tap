class CodexProcessJobs < Formula
  desc "Durable detached process jobs for Codex"
  homepage "https://github.com/joelfarthing/codex-process-jobs"
  url "https://github.com/joelfarthing/codex-process-jobs/releases/download/v0.2.0/codex-process-jobs-0.2.0.tgz"
  sha256 "c9586043ce50983cf6ec18b91e4898feed79e8c2cb2cf57ee0016060ee4b5e3c"
  license "Apache-2.0"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    libexec.install ".codex-plugin"
    bin.install_symlink libexec/"scripts/npm-cli.mjs" => "codex-process-jobs"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/codex-process-jobs version").strip
    assert_match "Doctor is read-only and made no changes.", shell_output("#{bin}/codex-process-jobs doctor")
  end
end
