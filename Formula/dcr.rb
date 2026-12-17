class Dcr < Formula
  desc "Cargo-like utility to manage C/C++ projects"
  homepage "https://dcr.dexoron.su"
  version "0.9.8"

  on_macos do
    on_intel do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.9.8/dcr-x86_64-apple-darwin-0.9.8"
      sha256 "8fde983bfcdbcb84c369f03f0cffb7594aefb8bb925e3dcca66bc760832b0c2a"
    end

    on_arm do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.9.8/dcr-aarch64-apple-darwin-0.9.8"
      sha256 "04006a566a441227514a6413569c81139aa425ebcab6c521732c37679b1cbfcc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.9.8/dcr-x86_64-unknown-linux-gnu-0.9.8"
      sha256 "5562a711fd28722abc26c1591777fe7911eca0b7e8c44d0e3327ba77d3af7f36"
    end

    on_arm do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.9.8/dcr-aarch64-unknown-linux-gnu-0.9.8"
      sha256 "66b7497e145cc9a249c61b4789b2f9239949cde2461b97c7564ea923c90f7281"
    end
  end

  resource "man-pages" do
    url "https://github.com/dexoron-dev/dcr/releases/download/v0.9.8/dcr-man-pages-0.9.8.tar.gz"
    sha256 "88f27ad3b0aa789df51990cd92a1a1c7b43e6fa7cad9d1f7b162a76ce9db42ca"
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
