class LlmxCli < Formula
  desc "Standalone headless CLI and daemon for LLMx"
  homepage "https://llmx.dev/"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://llmx.dev/downloads/llmx-macos-arm64", using: :nounzip
      sha256 "a14cd7cf055fc2a51f93dc7ecf6631c04af8d9fd6bba23d5cc8e747a069b7d13"
    end
  end

  on_linux do
    on_intel do
      url "https://llmx.dev/downloads/llmx-linux-x86_64-musl.tar.gz"
      sha256 "115842d6ea9297608f4f33cd2bb4d417a9149f2c3303ff74dacef6ddfd441145"
    end

    on_arm do
      url "https://llmx.dev/downloads/llmx-linux-aarch64-musl.tar.gz"
      sha256 "e6e9b5eb303752f5c28a69801f923e50cadae2c7caec68e2d59748a1d7671e3b"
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
