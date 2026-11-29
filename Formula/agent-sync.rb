class AgentSync < Formula
  desc "Portable control plane for Companion Intelligence agent harnesses"
  homepage "https://github.com/companionintelligence/CI-Agent-Sync"
  url "https://github.com/companionintelligence/CI-Agent-Sync/releases/download/v0.2.1/CI-Agent-Sync-0.2.1.tar.gz"
  sha256 "bdc790db732e355b7afbc1fe32ec1ddc71b434d73568c045ef0f76591a35e4e9"
  license "PolyForm-Noncommercial-1.0.0"

  depends_on "node"

  def install
    system "npm", "ci", "--omit=dev", "--ignore-scripts"
    libexec.install Dir["*"]
    # Dir["*"] skips hidden folders, and `agentctl validate` needs this file.
    (libexec/".agent-configs").install ".agent-configs/sync.yml.example"
    bin.install_symlink libexec/"bin/agentctl"
    bin.install_symlink libexec/"bin/agent-atlas"
  end

  test do
    assert_match "agentctl", shell_output("#{bin}/agentctl --help 2>&1")
    assert_match "Validation: 0 error(s)", shell_output("#{bin}/agentctl validate 2>&1")
  end
end
