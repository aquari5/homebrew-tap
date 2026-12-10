class OllamaGuard < Formula
  desc "API keys, quotas and usage stats for Ollama"
  homepage "https://github.com/aquari5/ollama-guard"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aquari5/ollama-guard/releases/download/v0.3.0/ollama-guard_darwin_arm64.tar.gz"
      sha256 "097e67ac935110ca393f30f91a5dd904cb6573e5527245a2f788cebd2453ae38"
    end
    on_intel do
      url "https://github.com/aquari5/ollama-guard/releases/download/v0.3.0/ollama-guard_darwin_amd64.tar.gz"
      sha256 "a2d4840b7efe8f8e4d28aee42fe062730f4db200d555b9c9a2c50c103d5e7650"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aquari5/ollama-guard/releases/download/v0.3.0/ollama-guard_linux_arm64.tar.gz"
      sha256 "70c1f78ea5f788acc298e777c5d186f713155810d4f7d6b07b4c42cd2db283e3"
    end
    on_intel do
      url "https://github.com/aquari5/ollama-guard/releases/download/v0.3.0/ollama-guard_linux_amd64.tar.gz"
      sha256 "441b159b1ac52485a0f53c179772a98c5379965ff9642ab68562c5b3add912f4"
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
