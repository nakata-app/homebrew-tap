cask "nakata" do
  arch arm: "aarch64"

  version "0.1.34"
  sha256 "8f59cf006c8f37f203b2d1ceaca0edd411e749182e9ee9e9d3697250c67fa8a7"

  url "https://github.com/nakata-app/nakata-releases/releases/download/v#{version}/Nakata_#{version}_#{arch}.dmg"
  name "Nakata"
  desc "Local-first AI coding agent desktop app with bundled CLI (bring your own key)"
  homepage "https://github.com/nakata-app/nakata"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "Nakata.app"

  zap trash: "~/Library/Application Support/com.nakata.desktop"

  caveats <<~EOS
    Nakata is Apache-2.0 open-source software (https://github.com/nakata-app/nakata).
    It is free forever with your own API key (OpenAI, Anthropic, DeepSeek, OpenRouter)
    or a local Ollama model, and no account is required. This macOS desktop build is
    Developer ID signed and Apple notarized.
  EOS
end
