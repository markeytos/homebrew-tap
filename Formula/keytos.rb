# The keytos formula for markeytos/homebrew-tap (Formula/keytos.rb), written by
# render-homebrew-formula.sh for each release. A formula rather than a cask, because Homebrew on
# Linux only installs formulae. Edit this template, never the generated file in the tap.
class Keytos < Formula
  desc "Command-line interface for Keytos EZCA, EZRADIUS and EZSSH"
  homepage "https://www.keytos.io"
  version "1.0.1"

  on_macos do
    on_arm do
      url "https://download.keytos.io/keytos-cli/1.0.1/keytos-osx-arm64.tar.gz"
      sha256 "51c918785d36b8407f7578e3fa44e5e2d223bad828ac898d4cdae6586a2dec52"
    end
    on_intel do
      url "https://download.keytos.io/keytos-cli/1.0.1/keytos-osx-x64.tar.gz"
      sha256 "cae8b3003b4dc03d6b822142f23537237639354cfea7f6ba15fb260dbd83fa7b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.keytos.io/keytos-cli/1.0.1/keytos-linux-arm64.tar.gz"
      sha256 "6c8fafc73edcd3c7025d00d46724fb062806a418342ca8b260575faefe18ec17"
    end
    on_intel do
      url "https://download.keytos.io/keytos-cli/1.0.1/keytos-linux-x64.tar.gz"
      sha256 "8c52b77a4225b860cb38185b40fe44c3c45ad699d440fe33a5836890ea8a811d"
    end
  end

  def install
    bin.install "keytos"
  end

  # The .NET runtime loads the system's ICU and OpenSSL; a minimal Linux image often has no ICU
  def caveats
    return unless OS.linux?

    <<~EOS
      keytos needs the ICU and OpenSSL libraries. If it stops with "Couldn't find a valid ICU
      package", install ICU: on Debian and Ubuntu, libicu-dev or the libicuNN package your
      release ships (libicu74 on Ubuntu 24.04, libicu72 on Debian 12).
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/keytos --version").strip
  end
end
