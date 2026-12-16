class AgentMemory < Formula
  include Language::Python::Virtualenv

  desc "File coding-agent sessions and git history, keep what a person approves"
  homepage "https://github.com/roune/agent-memory"
  # Each release sets url and sha256 to its sdist on PyPI, through
  # scripts/homebrew-formula in roune/agent-memory. The version comes from
  # the file name.
  url "https://files.pythonhosted.org/packages/7b/bf/b7337ded4c2c2c88846fd504d018349958aa13a203d50513fa9bb3b522ac/roune_agent_memory-0.4.1.tar.gz"
  sha256 "5f165ae85738846a75d262792546e38e705eab1e86c8fe2731af6660b2c10a68"
  # The review page's stylesheet, Pico CSS, is MIT.
  license all_of: ["PolyForm-Small-Business-1.0.0", "MIT"]

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      `agent-memory setup` starts the server, and it needs Docker:
      Docker Desktop, OrbStack or colima.

      `agent-memory install` writes editor hooks, but only after a yes.
    EOS
  end

  test do
    ENV["HOME"] = testpath
    assert_match version.to_s, shell_output("#{bin}/agent-memory --version")
    system bin/"agent-memory", "--help"
    refute_path_exists testpath/".claude"
  end
end
