class LlmxCli < Formula
  desc "Standalone headless CLI and daemon for LLMx"
  homepage "https://llmx.dev/"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://llmx.dev/downloads/llmx-macos-arm64", using: :nounzip
      sha256 "aa0411cd7464a7aaac07f9ee70a40d5f2d664e727376aab0d5546d88dc465af3"
    end
  end

  on_linux do
    on_intel do
      url "https://llmx.dev/downloads/llmx-linux-x86_64-musl.tar.gz"
      sha256 "9d57de7cf413fe7c61299e7222d2a0616f22d9b1a525ea335502cac55e5e2add"
    end

    on_arm do
      url "https://llmx.dev/downloads/llmx-linux-aarch64-musl.tar.gz"
      sha256 "020b0dbd670831ed4f74e229dec2092e2b65b91bf93b473f684881914f7ae611"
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
