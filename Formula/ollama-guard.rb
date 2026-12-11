class OllamaGuard < Formula
  desc "API keys, quotas and usage stats for Ollama"
  homepage "https://github.com/aquari5/ollama-guard"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aquari5/ollama-guard/releases/download/v0.4.0/ollama-guard_darwin_arm64.tar.gz"
      sha256 "cd75f4ea5943adee1f0e6fa863216afe6f58097f4e6de535cb3a029fa31e2194"
    end
    on_intel do
      url "https://github.com/aquari5/ollama-guard/releases/download/v0.4.0/ollama-guard_darwin_amd64.tar.gz"
      sha256 "5a8d778bcf07242d27d8e49a2ffefcf9ad179ef77568cb18adef4149ff6a64fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aquari5/ollama-guard/releases/download/v0.4.0/ollama-guard_linux_arm64.tar.gz"
      sha256 "4de7aa931198fa1429b5279fad82845fb6b39c74252f663e1fa2836b66707d3f"
    end
    on_intel do
      url "https://github.com/aquari5/ollama-guard/releases/download/v0.4.0/ollama-guard_linux_amd64.tar.gz"
      sha256 "b385d2ef42d11b06780d507833f09b0facac52acb5522371da20fc01f0d091fb"
    end
  end

  def install
    bin.install "ollama-guard"
  end

  def caveats
    <<~EOS
      Start it once in a terminal to get your admin key and dashboard password:
        ollama-guard
      To run it in the background and at login:
        ollama-guard install-service
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ollama-guard version")
  end
end
