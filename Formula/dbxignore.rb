class Dbxignore < Formula
  desc "Hierarchical .dropboxignore files for Dropbox"
  homepage "https://github.com/kiloscheffer/dbxignore"
  license "MIT"
  version "1.0.2"

  on_macos do
    on_arm do
      url "https://github.com/kiloscheffer/dbxignore/releases/download/v1.0.2/dbxignore"
      sha256 "3fc3b54660b85106681782f012e3136a5926e28f8807b9f81d4a03fef35e73de"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kiloscheffer/dbxignore/releases/download/v1.0.2/dbxignore-linux-x86_64.tar.gz"
      sha256 "ce6910b6608e7e12df371f18fdd556bf56aaafaadfed71b52495a86263b02265"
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
    assert_match "1.0.2", shell_output("#{bin}/dbxignore --version")
  end
end
