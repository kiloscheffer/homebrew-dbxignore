class Dbxignore < Formula
  desc "Hierarchical .dropboxignore files for Dropbox"
  homepage "https://github.com/kiloscheffer/dbxignore"
  license "MIT"
  version "1.0.4"

  on_macos do
    on_arm do
      url "https://github.com/kiloscheffer/dbxignore/releases/download/v1.0.3/dbxignore"
      sha256 "50af66fde975d6301a15ff8692d81171e073fe48b074d97ee6e0934ff3d397f6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kiloscheffer/dbxignore/releases/download/v1.0.4/dbxignore-linux-x86_64.tar.gz"
      sha256 "2add192cb382901c2b1ebfb2623a682a35d7df245c440ad504e5506e971ccfe4"
    end
  end

  def install
    chmod 0755, "dbxignore"
    bin.install "dbxignore"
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
