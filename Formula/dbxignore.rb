class Dbxignore < Formula
  desc "Hierarchical .dropboxignore files for Dropbox"
  homepage "https://github.com/kiloscheffer/dbxignore"
  license "MIT"
  version "1.0.5"

  on_macos do
    on_arm do
      url "https://github.com/kiloscheffer/dbxignore/releases/download/v1.0.5/dbxignore-macos-arm64.tar.gz"
      sha256 "93a062fe7ec97ecbb56696f9418d49a27860ca9637f9d6faad56f86e6ffb5e91"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kiloscheffer/dbxignore/releases/download/v1.0.5/dbxignore-linux-x86_64.tar.gz"
      sha256 "e6723aeee491696e88c6bbe02d6481739793c7e8d424866cf6e4596a878160f2"
    end
  end

  def install
    # The release tarball is a PyInstaller onedir bundle: the dbxignore
    # executable alongside an _internal/ dependency tree. Homebrew strips
    # the single top-level directory on extract, so the staged files are
    # the bundle contents directly. Place the whole tree under libexec and
    # symlink the executable onto PATH.
    libexec.install Dir["*"]
    chmod 0755, libexec/"dbxignore"
    bin.install_symlink libexec/"dbxignore"
  end

  def caveats
    <<~EOS
      dbxignore is installed but the daemon is not yet registered.

      Run `dbxignore install` once to register the daemon with your platform's
      service manager (launchd on macOS, systemd user unit on Linux).

      Run `dbxignore uninstall` before `brew uninstall dbxignore` to remove
      the service cleanly.
    EOS
  end

  test do
    assert_match "1.0.5", shell_output("#{bin}/dbxignore --version")
  end
end
