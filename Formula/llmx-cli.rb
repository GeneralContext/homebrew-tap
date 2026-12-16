class LlmxCli < Formula
  desc "Standalone headless CLI and daemon for LLMx"
  homepage "https://llmx.dev/"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://llmx.dev/downloads/llmx-macos-arm64", using: :nounzip
      sha256 "b13594d35165157b71cdfc9c519a780fb8e7d08247352b4ae070b21104b6cf8f"
    end
  end

  on_linux do
    on_intel do
      url "https://llmx.dev/downloads/llmx-linux-x86_64-musl.tar.gz"
      sha256 "63d88ee8d7f57122c9efe8af350f6296c65a151bf1cca2e8cce465dc5f1d98ea"
    end

    on_arm do
      url "https://llmx.dev/downloads/llmx-linux-aarch64-musl.tar.gz"
      sha256 "6dbf205d06cfc4311586b2de6326058af22ea89aa3f857a4e94b31c69fa74cd0"
    end
  end

  def install
    if File.exist?("llmx")
      bin.install "llmx"
    else
      bin.install "llmx-macos-arm64" => "llmx"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/llmx --version")
  end
end
