# The release workflow of jong-kyung/rexview writes this file.
class Rexview < Formula
  desc "Terminal diff viewer for Rex with narrative LLM walkthroughs"
  homepage "https://github.com/jong-kyung/rexview"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jong-kyung/rexview/releases/download/v0.3.0/rexview-aarch64-apple-darwin.tar.gz"
      sha256 "a77bd0aa7180339fa50f304a68e87b0865889aa6488cf2e48c4205e16bb405cb"
    end
    on_intel do
      url "https://github.com/jong-kyung/rexview/releases/download/v0.3.0/rexview-x86_64-apple-darwin.tar.gz"
      sha256 "5b26db6fd28b6462feee16ad80d249cf20ba897795804187329f03c352945b23"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jong-kyung/rexview/releases/download/v0.3.0/rexview-aarch64-unknown-linux-musl.tar.gz"
      sha256 "916ef9147d77d54d010e7701350962736d74368a2e4b25cd34daf51e70f97e5c"
    end
    on_intel do
      url "https://github.com/jong-kyung/rexview/releases/download/v0.3.0/rexview-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5e9b44f718709bb55bc4212d11cac7dd573686eab55b11e7b35a7e9a1f133170"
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
