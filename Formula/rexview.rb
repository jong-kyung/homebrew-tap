# The release workflow of jong-kyung/rexview writes this file.
class Rexview < Formula
  desc "Terminal diff viewer for Rex with narrative LLM walkthroughs"
  homepage "https://github.com/jong-kyung/rexview"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jong-kyung/rexview/releases/download/v0.2.0/rexview-aarch64-apple-darwin.tar.gz"
      sha256 "3be232e109fc2200e45d98a874cba1f832287c6b3b2da0f00631afc795b47e8a"
    end
    on_intel do
      url "https://github.com/jong-kyung/rexview/releases/download/v0.2.0/rexview-x86_64-apple-darwin.tar.gz"
      sha256 "e99a2111872ba7422167d83ecad1ba1de58b2c7f14771591f90b817e097a93d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jong-kyung/rexview/releases/download/v0.2.0/rexview-aarch64-unknown-linux-musl.tar.gz"
      sha256 "53856d0b856a5af6af811c81bd93019ec20527eb50c392563164e6a238f91275"
    end
    on_intel do
      url "https://github.com/jong-kyung/rexview/releases/download/v0.2.0/rexview-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fde639f61a5781069980738f045f1c8460631569f2c144c4b74c193e4cfa80a5"
    end
  end

  def install
    bin.install "rexview"
  end

  def caveats
    <<~TEXT
      Run "rexview install" to open rexview from Rex with shift+cmd+r,
      or "rexview skill" for the agent skill alone.
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexview --version")
  end
end
