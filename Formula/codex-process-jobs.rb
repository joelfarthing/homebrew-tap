class CodexProcessJobs < Formula
  desc "Durable detached process jobs for Codex"
  homepage "https://github.com/joelfarthing/codex-process-jobs"
  url "https://github.com/joelfarthing/codex-process-jobs/releases/download/v0.2.1/codex-process-jobs-0.2.1.tgz"
  sha256 "fe98fd4d4ccb8c999febc73fed9abd3589d32447a85570699924378355a9796b"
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
