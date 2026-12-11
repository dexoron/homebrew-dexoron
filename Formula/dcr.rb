class Dcr < Formula
  desc "Cargo-like utility to manage C/C++ projects"
  homepage "https://dcr.dexoron.su"
  version "0.9.7"

  on_macos do
    on_intel do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.9.7/dcr-x86_64-apple-darwin-0.9.7"
      sha256 "905d052701be1a476cf72730bd8396b20b826583aad44c79f388ea292a0f97d4"
    end

    on_arm do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.9.7/dcr-aarch64-apple-darwin-0.9.7"
      sha256 "9e554eff61400d109dadcb55e53f2c91cda7936b6c171cccdd4adff688e4f456"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.9.7/dcr-x86_64-unknown-linux-gnu-0.9.7"
      sha256 "5aeb66c673fc9d219d7c0ab63aef5f13bcb46243dbfcf62a76014864330cf63a"
    end

    on_arm do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.9.7/dcr-aarch64-unknown-linux-gnu-0.9.7"
      sha256 "f61337ae27d3181c499d90556c36a0b798473553855549de3ef06d94e012c460"
    end
  end

  resource "man-pages" do
    url "https://github.com/dexoron-dev/dcr/releases/download/v0.9.7/dcr-man-pages-0.9.7.tar.gz"
    sha256 "8e6cc514e766226abf518b40ee1d69b9647efdfa0a427fcd7987ac1a41efac26"
  end

  def install
    bin.install Dir["dcr*"].first => "dcr"

    resource("man-pages").stage do
      man1.install Dir["usr/share/man/man1/*.1"]
    end
  end

  test do
    system "#{bin}/dcr", "--version"
  end
end
