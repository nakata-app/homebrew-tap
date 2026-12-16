class Nakata < Formula
  desc "Open-source provider-agnostic coding CLI with parallel subagents"
  homepage "https://github.com/nakata-app/nakata"
  version "0.1.39"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nakata-app/nakata/releases/download/v0.1.39/nakata-v0.1.39-darwin-arm64.tar.gz"
      sha256 "07a7caadee749a8522afeb46b95797c877835afa256eb1e236f12c141b6325a3"
    end
    on_intel do
      url "https://github.com/nakata-app/nakata/releases/download/v0.1.39/nakata-v0.1.39-darwin-x64.tar.gz"
      sha256 "61951df6283c37f06976479aadb38020176b15c722356cde7d679e1da4013575"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nakata-app/nakata/releases/download/v0.1.39/nakata-v0.1.39-linux-arm64.tar.gz"
      sha256 "662624f277dd780f5924f1e48d26f7b3febf7256b1dea2cb2650a16ef40ec995"
    end
    on_intel do
      url "https://github.com/nakata-app/nakata/releases/download/v0.1.39/nakata-v0.1.39-linux-x64.tar.gz"
      sha256 "70e6b8c98d0d9b6dfec3a8b22ac693e23bbcad289f8bd9d56a18afc6f051588a"
    end
  end

  def install
    bin.install "nakata"
  end

  test do
    assert_match "nakata #{version}", shell_output("#{bin}/nakata --version")
  end
end
