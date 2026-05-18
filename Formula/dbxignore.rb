class Dbxignore < Formula
  desc "Hierarchical .dropboxignore files for Dropbox"
  homepage "https://github.com/kiloscheffer/dbxignore"
  license "MIT"
  version "1.0.3"

  on_macos do
    on_arm do
      url "https://github.com/kiloscheffer/dbxignore/releases/download/v1.0.3/dbxignore"
      sha256 "50af66fde975d6301a15ff8692d81171e073fe48b074d97ee6e0934ff3d397f6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kiloscheffer/dbxignore/releases/download/v1.0.3/dbxignore-linux-x86_64.tar.gz"
      sha256 "897583a32102606f8a6d28ceab40b0b553037207aca041503ba776d421462cce"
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
    assert_match "1.0.3", shell_output("#{bin}/dbxignore --version")
  end
end
