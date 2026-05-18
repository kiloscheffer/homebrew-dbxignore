class Dbxignore < Formula
  desc "Hierarchical .dropboxignore files for Dropbox"
  homepage "https://github.com/kiloscheffer/dbxignore"
  license "MIT"
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/kiloscheffer/dbxignore/releases/download/v1.0.0/dbxignore"
      sha256 "96ef0123ca1a6181f01396555ca6737abcce1d1ed051a2852e1385d07e4641a5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kiloscheffer/dbxignore/releases/download/v1.0.0/dbxignore-linux-x86_64.tar.gz"
      sha256 "e8d810cb0607466adabb45cb9948bc7ed4921aa379723d8ad9ba1cce6603b4df"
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
    assert_match "1.0.0", shell_output("#{bin}/dbxignore --version")
  end
end
