cask "llmx" do
  version "0.1.0"
  sha256 "02880816ec8b101cbdba05c9412a5cc14081f0daff646450a4d76cac05c12407"

  url "https://llmx.dev/downloads/LLMx-macos-arm64.tar.gz?v=#{version}"
  name "LLMx"
  desc "Fast, minimalist Agentic Swarm Development Environment"
  homepage "https://llmx.dev/"

  livecheck do
    url "https://llmx.dev/downloads/latest.json"
    strategy :json do |json|
      json["tag_name"]&.delete_prefix("v")
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "LLMx.app"
  binary "#{appdir}/LLMx.app/Contents/MacOS/llmx"

  zap trash: "~/.llmx"

  caveats <<~EOS
    Preview builds are currently ad-hoc signed. If macOS Gatekeeper blocks first launch, run:
      xattr -cr "#{appdir}/LLMx.app"
    or reinstall with:
      brew install --cask --no-quarantine generalcontext/tap/llmx
  EOS
end
