class Dbxignore < Formula
  desc "Hierarchical .dropboxignore files for Dropbox"
  homepage "https://github.com/kiloscheffer/dbxignore"
  license "MIT"
  version "1.0.4"

  on_macos do
    on_arm do
      url "https://github.com/kiloscheffer/dbxignore/releases/download/v1.0.4/dbxignore-macos-arm64.tar.gz"
      sha256 "7bf6085977a2a786e2afadac0a0e6e1efb9b0ede41736f43acd479a753f26f0d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kiloscheffer/dbxignore/releases/download/v1.0.4/dbxignore-linux-x86_64.tar.gz"
      sha256 "2add192cb382901c2b1ebfb2623a682a35d7df245c440ad504e5506e971ccfe4"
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
    assert_match "1.0.4", shell_output("#{bin}/dbxignore --version")
  end
end
