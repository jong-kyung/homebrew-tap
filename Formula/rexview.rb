# The release workflow of jong-kyung/rexview writes this file.
class Rexview < Formula
  desc "Terminal diff viewer for Rex with narrative LLM walkthroughs"
  homepage "https://github.com/jong-kyung/rexview"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jong-kyung/rexview/releases/download/v0.1.0/rexview-aarch64-apple-darwin.tar.gz"
      sha256 "45029d377849e725e5d524e7fceac9897c4d29ab420ac886394b1bac624394d4"
    end
    on_intel do
      url "https://github.com/jong-kyung/rexview/releases/download/v0.1.0/rexview-x86_64-apple-darwin.tar.gz"
      sha256 "c0686b1bd5c0cc8a97f00b1abcdc65d418315e1dba612660744cc9d4f7499c38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jong-kyung/rexview/releases/download/v0.1.0/rexview-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e4309eeb40302e23593d3811ff666b7f349a4f1095c8e64b17cba651ed1efb42"
    end
    on_intel do
      url "https://github.com/jong-kyung/rexview/releases/download/v0.1.0/rexview-x86_64-unknown-linux-musl.tar.gz"
      sha256 "46f69b0c2f7a55158e22d7761ec4069c4fac37b4671ea6907c38c7c39ea19bd3"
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
