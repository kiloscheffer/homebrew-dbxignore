# homebrew-dbxignore

[Homebrew](https://brew.sh) tap for [dbxignore](https://github.com/kiloscheffer/dbxignore).

## Install

```bash
brew tap kiloscheffer/dbxignore
brew install dbxignore
```

After install, register the daemon:

```bash
dbxignore install
```

`dbxignore install` registers a launchd LaunchAgent on macOS or a systemd user unit on Linux. Run `dbxignore uninstall` before `brew uninstall dbxignore` to remove the service cleanly.

## Supported platforms

- macOS arm64 (Apple Silicon) — installs the Mach-O binary from GitHub Releases
- Linux x86_64 — installs the ELF binary from GitHub Releases

Intel macOS and other Linux architectures are not currently shipped as binaries; install via PyPI (`uv tool install dbxignore` or `pip install dbxignore`) instead.

## License

MIT
