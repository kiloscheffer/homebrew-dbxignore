class Dbxignore < Formula
  desc "Hierarchical .dropboxignore files for Dropbox"
  homepage "https://github.com/kiloscheffer/dbxignore"
  license "MIT"
  version "1.0.6"

  on_macos do
    on_arm do
      url "https://github.com/kiloscheffer/dbxignore/releases/download/v1.0.6/dbxignore-macos-arm64.tar.gz"
      sha256 "f5a3593c7ed76450a12e91fdb0377e72aa03958b223b2e8a61ffcc4c575c43d5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kiloscheffer/dbxignore/releases/download/v1.0.6/dbxignore-linux-x86_64.tar.gz"
      sha256 "87196d615d525d16f2b31af27b6d97c122c2beee326db5764cfa801719da32bc"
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
    assert_match "1.0.6", shell_output("#{bin}/dbxignore --version")
  end
end
