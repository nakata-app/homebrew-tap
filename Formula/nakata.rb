class Nakata < Formula
  desc "Open-source provider-agnostic coding CLI with parallel subagents"
  homepage "https://github.com/nakata-app/nakata"
  version "0.1.38"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nakata-app/nakata/releases/download/v0.1.38/nakata-v0.1.38-darwin-arm64.tar.gz"
      sha256 "36e82b43934220d163f8ef6807cfaf193c6cef97a78be51a6dd518cb213ce025"
    end
    on_intel do
      url "https://github.com/nakata-app/nakata/releases/download/v0.1.38/nakata-v0.1.38-darwin-x64.tar.gz"
      sha256 "df947c1647b9a8520a7bd1e4ec65c745a0b8f83f0063c9e04549ed58c7d0f86f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nakata-app/nakata/releases/download/v0.1.38/nakata-v0.1.38-linux-arm64.tar.gz"
      sha256 "4756ad7ccd63ae266020e5763293a2a03fe6880dea95fb98cf1e2a7f938bd97d"
    end
    on_intel do
      url "https://github.com/nakata-app/nakata/releases/download/v0.1.38/nakata-v0.1.38-linux-x64.tar.gz"
      sha256 "9730c12bd093e612b5b2e37cd336e8c9be0522427c3ed37752651c50522010fc"
    end
  end

  def install
    bin.install "nakata"
  end

  test do
    assert_match "nakata #{version}", shell_output("#{bin}/nakata --version")
  end
end
