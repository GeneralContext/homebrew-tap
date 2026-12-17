class LlmxCli < Formula
  desc "Standalone headless CLI and daemon for LLMx"
  homepage "https://llmx.dev/"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://llmx.dev/downloads/llmx-macos-arm64", using: :nounzip
      sha256 "b51360a8617321049b2c51227c650143d1c90e13f4cbb34de05a09c0325afbe9"
    end
  end

  on_linux do
    on_intel do
      url "https://llmx.dev/downloads/llmx-linux-x86_64-musl.tar.gz"
      sha256 "d20bf744fc9abd50ca9f7221b8a43d9339b58b332560c39fddd8bac2b4cebce0"
    end

    on_arm do
      url "https://llmx.dev/downloads/llmx-linux-aarch64-musl.tar.gz"
      sha256 "ae876222da18844eba52118c63b28615b6ba2b08e28ce75ee1ea42223d4c74c3"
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
