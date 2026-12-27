class Nakata < Formula
  desc "Open-source provider-agnostic coding CLI with parallel subagents"
  homepage "https://github.com/nakata-app/nakata"
  version "0.1.41"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nakata-app/nakata/releases/download/v0.1.41/nakata-v0.1.41-darwin-arm64.tar.gz"
      sha256 "738a7f6b975240a4158ae1fa1aea29c5ca3c515e74d1043026aa6db420282e2f"
    end
    on_intel do
      url "https://github.com/nakata-app/nakata/releases/download/v0.1.41/nakata-v0.1.41-darwin-x64.tar.gz"
      sha256 "2d62ac5091319f3fa3ca8cf3190e6c401009417b1c296b8620d22d29d90a28cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nakata-app/nakata/releases/download/v0.1.41/nakata-v0.1.41-linux-arm64.tar.gz"
      sha256 "55e5a38b2aeb54d7f37ab55e887efae9a6dd02555f39b6e81a1ee966a10abf0c"
    end
    on_intel do
      url "https://github.com/nakata-app/nakata/releases/download/v0.1.41/nakata-v0.1.41-linux-x64.tar.gz"
      sha256 "b131c863c4db61357b8acea34b4e7ae652b49657653c045bd8eb4ef621ac8807"
    end
  end

  def install
    bin.install "nakata"
  end

  test do
    assert_match "nakata #{version}", shell_output("#{bin}/nakata --version")
  end
end
