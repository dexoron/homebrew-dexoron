class Dcr < Formula
  desc "Cargo-like utility to manage C/C++ projects"
  homepage "https://dcr.dexoron.su"
  version "0.10.0"

  on_macos do
    on_intel do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.10.0/dcr-x86_64-apple-darwin-0.10.0"
      sha256 "bf013a4760e19bb13b144f364e1587e1f30afd0d1feda3f14230250a7b44d153"
    end

    on_arm do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.10.0/dcr-aarch64-apple-darwin-0.10.0"
      sha256 "81bcef3708c69ce83d9ea03e35617c70b3c6f7681f7c07f669c614c90d045970"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.10.0/dcr-x86_64-unknown-linux-gnu-0.10.0"
      sha256 "ea3a55fcfb53fade36e13f1edf930365f322551effc3e0c1ab5a3f256b8e59ea"
    end

    on_arm do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.10.0/dcr-aarch64-unknown-linux-gnu-0.10.0"
      sha256 "d786d61f95a272da84cd1c7d4a4f3492f01453248893178bc8aade9f875fb946"
    end
  end

  resource "man-pages" do
    url "https://github.com/dexoron-dev/dcr/releases/download/v0.10.0/dcr-man-pages-0.10.0.tar.gz"
    sha256 "a7cf352cc23e7f85a0adf4776d02ccf84fb3ee7780ead3d98df6981678b5b305"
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
