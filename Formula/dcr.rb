class Dcr < Formula
  desc "Cargo-like utility to manage C/C++ projects"
  homepage "https://dcr.dexoron.su"
  version "0.10.1"

  on_macos do
    on_intel do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.10.1/dcr-x86_64-apple-darwin-0.10.1"
      sha256 "9426772b0c4b87554376036f5e71acc1142f6a0d5e716758c849008845d34a95"
    end

    on_arm do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.10.1/dcr-aarch64-apple-darwin-0.10.1"
      sha256 "5d3d5fd419f076b443202dfbfb1070eda9c636d19f551d3d0661e8a174eb2c3c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.10.1/dcr-x86_64-unknown-linux-gnu-0.10.1"
      sha256 "b3ae52b608dbc4e878bfbbabb0e69c21e350601118b431ebdda4bbfc360d1c66"
    end

    on_arm do
      url "https://github.com/dexoron-dev/dcr/releases/download/v0.10.1/dcr-aarch64-unknown-linux-gnu-0.10.1"
      sha256 "c441a70946e16d859a227671ba65c6ddfaf41ac4ce9c568523d7ed45b0dc0fb2"
    end
  end

  resource "man-pages" do
    url "https://github.com/dexoron-dev/dcr/releases/download/v0.10.1/dcr-man-pages-0.10.1.tar.gz"
    sha256 "afbc056df47f26f883a695bfe1c85a0a1979961f20a75f5d1a87d8dc8300f6b6"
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
