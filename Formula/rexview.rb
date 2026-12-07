# The release workflow of jong-kyung/rexview writes this file.
class Rexview < Formula
  desc "Terminal diff viewer for Rex with narrative LLM walkthroughs"
  homepage "https://github.com/jong-kyung/rexview"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jong-kyung/rexview/releases/download/v0.3.1/rexview-aarch64-apple-darwin.tar.gz"
      sha256 "6e12299fcaedb6b95ab3db309e79c17c8c1be4b393b6cb6d68b0e4adf852d22f"
    end
    on_intel do
      url "https://github.com/jong-kyung/rexview/releases/download/v0.3.1/rexview-x86_64-apple-darwin.tar.gz"
      sha256 "f677866327df6e76d0fdac3f5aab709d9de44dd8acbefd64fda43f23a2e4a160"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jong-kyung/rexview/releases/download/v0.3.1/rexview-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a15d17654b447c6c8d934aaef74b4ed033417928b1a76fff0aa1fa17dc4d3852"
    end
    on_intel do
      url "https://github.com/jong-kyung/rexview/releases/download/v0.3.1/rexview-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9dd09b2c07a644900082e112783924260c1409a28374311fac646c176aa5a04e"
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
