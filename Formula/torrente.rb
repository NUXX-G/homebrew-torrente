# Homebrew formula for the tap NUXX-G/homebrew-torrente (generated for each release by
# scripts/package-manifests.js; @...@ fields are filled from the signed SHA256SUMS).
class Torrente < Formula
  desc "Private BitTorrent client that works only over I2P"
  homepage "https://github.com/NUXX-G/torrente"
  license "MIT"

  # One universal archive serves both Mac architectures.
  on_macos do
    on_arm do
      url "https://github.com/NUXX-G/torrente/releases/download/v0.1.0/torrente-0.1.0-macos-universal.tar.gz"
      sha256 "8c3e669be09d7263d64c0de1d58b1165f10a7f5305ae715f390ae7d27b3c5c79"
    end
    on_intel do
      url "https://github.com/NUXX-G/torrente/releases/download/v0.1.0/torrente-0.1.0-macos-universal.tar.gz"
      sha256 "8c3e669be09d7263d64c0de1d58b1165f10a7f5305ae715f390ae7d27b3c5c79"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NUXX-G/torrente/releases/download/v0.1.0/torrente-0.1.0-x86_64-linux.tar.gz"
      sha256 "b1fab38f5c1a982587ace231e5cf56a704d1c7234732623a138215c0d4150168"
    end
    on_arm do
      url "https://github.com/NUXX-G/torrente/releases/download/v0.1.0/torrente-0.1.0-aarch64-linux.tar.gz"
      sha256 "f188d1b9a56cd170a9c20d616e8c177e1b234a444b68d3ca5ea3abc988ba7df7"
    end
  end

  def install
    bin.install "torrente"
    # The bundled I2P router: torrente looks for it in ../libexec/torrente.
    (libexec/"torrente").install "i2pd", "certificates", "i2pd-LICENSE.txt"
    doc.install "README.md", "README.es.md", "THIRD-PARTY.md"
  end

  def caveats
    <<~EOS
      Run `torrente` to start: a short assistant sets everything up.
      `torrente doctor` checks the router, folders and permissions.
      Update with `brew upgrade torrente`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/torrente --version")
  end
end
