class LlmxCli < Formula
  desc "Standalone headless CLI and daemon for LLMx"
  homepage "https://llmx.dev/"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://llmx.dev/downloads/llmx-macos-arm64", using: :nounzip
      sha256 "a97547e0eb07849eda7412f16e1f9edb34159fb299b0b4bc86f44e1884450cd7"
    end
  end

  on_linux do
    on_intel do
      url "https://llmx.dev/downloads/llmx-linux-x86_64-musl.tar.gz"
      sha256 "34cda38381d967867e44a6133902ed97da16d49d4dcb79b26f767155084b972c"
    end

    on_arm do
      url "https://llmx.dev/downloads/llmx-linux-aarch64-musl.tar.gz"
      sha256 "a319d12f0076af91e8197af9d7561fd4440feef746e500f52a6e00eb6b5beb7f"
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
