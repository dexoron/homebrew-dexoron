class Dcr < Formula
  desc "Cargo-like utility to manage C/C++ projects"
  homepage "https://dcr.dexoron.su"
  version "0.9.9"

  on_macos do
    on_intel do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.9.9/dcr-x86_64-apple-darwin-0.9.9"
      sha256 "8f9320d9fc0274040aa144adf315800b65bd8e67fb82fa23d84e68d290d8300b"
    end

    on_arm do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.9.9/dcr-aarch64-apple-darwin-0.9.9"
      sha256 "aaf7c369dee3c233b32915970f1c6b89914ac778db582751496b3930efec0303"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.9.9/dcr-x86_64-unknown-linux-gnu-0.9.9"
      sha256 "c41205fbbef0a1e65e46c2f03f9078ec60113ccc4c3367f7603a8879818af6b3"
    end

    on_arm do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.9.9/dcr-aarch64-unknown-linux-gnu-0.9.9"
      sha256 "efc5bd2b20fa4343c1ac0857dec64ed4cb74a1b86e85f9bcb90d13c74547e772"
    end
  end

  resource "man-pages" do
    url "https://github.com/dexoron-dev/dcr/releases/download/v0.9.9/dcr-man-pages-0.9.9.tar.gz"
    sha256 "c058168ad39f77c0779268d61a33cf65f474d94c17bc5819905373efc2f13836"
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
