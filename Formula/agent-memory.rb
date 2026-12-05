class AgentMemory < Formula
  include Language::Python::Virtualenv

  desc "File coding-agent sessions and git history, keep what a person approves"
  homepage "https://github.com/roune/agent-memory"
  # Each release sets url and sha256 to its sdist on PyPI, through
  # scripts/homebrew-formula in roune/agent-memory. The version comes from
  # the file name.
  url "https://files.pythonhosted.org/packages/8c/aa/4c850a173b6ea262aa3feb01196ce486012510b9c48bd727d98c7c55b232/roune_agent_memory-0.4.0.tar.gz"
  sha256 "5f6898925c8114bb96953c2f9b8f3bf9c2194513f57378a7179686df6711abbe"
  # The review page's stylesheet, Pico CSS, is MIT.
  license all_of: ["PolyForm-Small-Business-1.0.0", "MIT"]

  bottle do
    root_url "https://github.com/roune/homebrew-tap/releases/download/agent-memory-0.4.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "8f6e7b7f440fe328305f85e4bedd825362aab992ae1cf0ca85b25e3fa76a6713"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "9f34dfb14d0fb080dc4a1d38201d753e935b31c73ad55b685ab3c2494983d3f6"
  end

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
