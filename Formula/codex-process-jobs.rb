class CodexProcessJobs < Formula
  desc "Durable detached process jobs for Codex"
  homepage "https://github.com/joelfarthing/codex-process-jobs"
  url "https://github.com/joelfarthing/codex-process-jobs/releases/download/v0.2.2/codex-process-jobs-0.2.2.tgz"
  sha256 "c4737d08958fd91cad0094f2584cb06a3f668c1065d90f3f4917fb133de80a77"
  license "Apache-2.0"
  deprecate! date: "2026-07-24", because: "is now distributed through the OpenAI Plugins Directory"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    libexec.install ".codex-plugin"
    bin.install_symlink libexec/"scripts/npm-cli.mjs" => "codex-process-jobs"
  end

  def caveats
    <<~EOS
      Homebrew distribution is deprecated and frozen at CPJ 0.2.2. Future
      releases are distributed through the OpenAI Plugins Directory.

      To migrate:
        1. Let tracked jobs finish.
        2. Remove the personal Codex Process Jobs provider.
        3. Run: brew uninstall codex-process-jobs
        4. Restart Codex.
        5. Install Codex Process Jobs from the Plugins Directory.
        6. Restart again, review /hooks, and verify a fresh task.

      The optional managed AGENTS.md block is provider-independent and may remain.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/codex-process-jobs version").strip
    assert_match "Doctor is read-only and made no changes.", shell_output("#{bin}/codex-process-jobs doctor")
  end
end
