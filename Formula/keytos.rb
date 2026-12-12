# The keytos formula for markeytos/homebrew-tap (Formula/keytos.rb), written by
# render-homebrew-formula.sh for each release. A formula rather than a cask, because Homebrew on
# Linux only installs formulae. Edit this template, never the generated file in the tap.
class Keytos < Formula
  desc "Command-line interface for Keytos EZCA, EZRADIUS and EZSSH"
  homepage "https://www.keytos.io"
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://download.keytos.io/keytos-cli/1.0.0/keytos-osx-arm64.tar.gz"
      sha256 "e5afa03808aa863165e67a5449516526a810db0bcbb2e2a144f8eb701fe03da9"
    end
    on_intel do
      url "https://download.keytos.io/keytos-cli/1.0.0/keytos-osx-x64.tar.gz"
      sha256 "4eafa5c3869ab23a6d410bf45ba1ef99f680cd0c567997e75472d59d050cac94"
    end
  end

  on_linux do
    on_arm do
      url "https://download.keytos.io/keytos-cli/1.0.0/keytos-linux-arm64.tar.gz"
      sha256 "e42fb4810a351a7043f825c6cd48aa643d31fb9f76c6bbb56f2f5f1ba55f6550"
    end
    on_intel do
      url "https://download.keytos.io/keytos-cli/1.0.0/keytos-linux-x64.tar.gz"
      sha256 "5062f8653edbef389ddd982f7723e17172c83b8ff3780d2963acedecb4dd38ed"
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
