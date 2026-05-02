# homebrew-punch

Homebrew tap for [Punch](https://github.com/punchproxy/punch) — a small,
programmable proxy stack with a TUN engine, smart DNS, and relay selection.

## Install

```sh
brew tap punchproxy/punch
brew install punch
```

## Run as a service

`punchd` opens a TUN device and updates system routes / DNS, so it must run
as root. `brew services` will install it as a LaunchDaemon (macOS) or systemd
unit (Linuxbrew).

```sh
sudo brew services start punch
sudo brew services stop punch
sudo brew services restart punch
```

Runtime state lives under `$(brew --prefix)/var/punch`, logs under
`$(brew --prefix)/var/log/punch.log`.

Inspect or change a running daemon with `punchctl`:

```sh
punchctl status
punchctl dns upstreams
punchctl relaygroups
```

## Upgrade

```sh
brew update
brew upgrade punch
sudo brew services restart punch
```

## Uninstall

```sh
sudo brew services stop punch
brew uninstall punch
brew untap punchproxy/punch
```

## Reporting issues

Formula issues: open an issue here.
Punch issues: <https://github.com/punchproxy/punch/issues>.
