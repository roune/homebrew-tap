class AgentMemory < Formula
  include Language::Python::Virtualenv

  desc "File coding-agent sessions and git history, keep what a person approves"
  homepage "https://github.com/roune/agent-memory"
  # Each release sets url and sha256 to its sdist on PyPI, through
  # scripts/homebrew-formula in roune/agent-memory. The version comes from
  # the file name.
  url "https://files.pythonhosted.org/packages/2a/69/a9c7809135f60265566bd85a542b536a317e7979f96c0f13f6da870fbf21/roune_agent_memory-0.3.0.tar.gz"
  sha256 "d114c95e576639e51aaab1d304ff69cb83241cb6efcdc3891e93b5ad52badd93"
  license "PolyForm-Noncommercial-1.0.0"

  bottle do
    root_url "https://github.com/roune/homebrew-tap/releases/download/agent-memory-0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "26e5a13f54b5233acd2e5e2f60ebb033eea016aa89a127cc77eeed4da3f6f45c"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2cd26f80d0b9226311931da42cb8085bbf752357238c23ed16db3c2ac940bd28"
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
