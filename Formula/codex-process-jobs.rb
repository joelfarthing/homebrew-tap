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

  def caveats
    <<~EOS
      Homebrew installed the versioned management command. It did not install or
      update the Codex plugin snapshot.

      Tell Codex:
        Finish installing or updating Codex Process Jobs on this host. Run the
        read-only preview first, preserve or explicitly choose my agent-policy
        scope, and ask before applying it.

      Or inspect the two-phase commands:
        codex-process-jobs install --help
        codex-process-jobs update --help

      After applying, restart every Codex client, review /hooks, and start a fresh
      task.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/codex-process-jobs version").strip
    assert_match "Doctor is read-only and made no changes.", shell_output("#{bin}/codex-process-jobs doctor")
  end
end
