cask "nakata" do
  arch arm: "aarch64"

  version "0.1.34"
  sha256 "8f59cf006c8f37f203b2d1ceaca0edd411e749182e9ee9e9d3697250c67fa8a7"

  url "https://github.com/nakata-app/nakata-releases/releases/download/v#{version}/Nakata_#{version}_#{arch}.dmg"
  name "Nakata"
  desc "Local-first AI coding agent desktop app with bundled CLI (bring your own key)"
  homepage "https://github.com/nakata-app/nakata-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "Nakata.app"

  zap trash: "~/Library/Application Support/com.nakata.desktop"

  caveats <<~EOS
    Nakata is closed-source software. The single-agent core is free forever with
    your own API key (OpenAI, Anthropic, DeepSeek) or a local Ollama model, and
    no account is required. The app is Developer ID signed and Apple notarized.
  EOS
end
