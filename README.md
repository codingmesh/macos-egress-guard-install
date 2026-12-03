# macOS Egress Guard installer

macOS Egress Guard uses PF and launchd to block new direct connections from
physical network interfaces to Anthropic's documented API endpoints. Other
public IPv6 traffic remains subject to the Mac's existing network policy.
This repository distributes the installer, documentation and versioned assets.

## Install on macOS

Run as a regular user. The installer downloads v0.1.1 over HTTPS, verifies the
archive against its pinned SHA-256 digest, and asks for administrator access
when applying the configuration. It uses tools shipped with macOS.

```sh
installer=$(curl -qfsSL https://raw.githubusercontent.com/codingmesh/macos-egress-guard-install/main/install.sh) && test -n "$installer" && /bin/bash -c "$installer"
```

To review the script first or pin the installer itself, download it from the
[v0.1.1 tag](https://github.com/codingmesh/macos-egress-guard-install/blob/v0.1.1/install.sh).
The [release](https://github.com/codingmesh/macos-egress-guard-install/releases/tag/v0.1.1)
also contains the archive and its checksum manifest.

### Preflight and automation

Append `-- --check` to the command to verify the archive and check local
prerequisites without changing the firewall. For managed machines, append
`-- --non-interactive` to use existing non-interactive sudo authorization.
A missing authorization fails the command. The shell starts the installer only
after the download completes successfully.

### Status and uninstall

```sh
sudo /usr/local/sbin/claude-killswitch status
sudo /usr/local/sbin/claude-killswitch uninstall
```

Updates can be installed with the same install command. To run the shipped
acceptance tools, download and verify the release archive and see its README.
The tested scope is direct TCP 443 to the current IPv4 and native IPv6
addresses of api.anthropic.com, with an ordinary connection on the physical
interface as a control. Live NAT64 and UDP/QUIC acceptance are outside that
result. The guard does not select a proxy exit or change DNS.

## License and upstream

The published archive includes the upstream MIT license, copyright notice and
attribution. The upstream baseline is
[W0gdx/claude-killswitch-macos v1.0.4](https://github.com/W0gdx/claude-killswitch-macos/tree/b9ff522e6de3ce3f0722effc35359831ced05bfa).
See [LICENSE](LICENSE).
