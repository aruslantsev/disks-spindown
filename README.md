# disks-spindown

Daemon that spins down HDDs after a period of inactivity. Useful when drives are rarely used and firmware APM via `hdparm -B` does not work well.

It polls `/proc/diskstats` and, after `timeout` seconds with no I/O change, checks standby state with `smartctl -n standby` and runs `hdparm -yY` on the device.

## Dependencies

- bash 4+ (associative arrays)
- hdparm
- smartmontools (`smartctl`)

## Configuration

Config file: `/etc/disks-spindown.conf`

| Key | Default | Description |
|-----|---------|-------------|
| `disks` | *(required)* | Space-separated disk basenames, e.g. `disks="sdb sdc"` |
| `timeout` | `1800` | Idle seconds before spindown |
| `polling_interval` | `60` | Seconds between polls |

**Do not list the system/root disk.** Spindown of the OS drive can cause severe latency or hangs. The daemon refuses to start if `disks` is empty.

Example:

```bash
timeout=5400
polling_interval=600
disks="sdb sdc"
```

## Service managers

**systemd** (packaged unit):

```bash
systemctl enable --now disks-spindown
```

**OpenRC** (init script installed as `/etc/init.d/disks-spindown`):

```bash
rc-update add disks-spindown default
rc-service disks-spindown start
```

Both start `/usr/bin/disks-spindown /etc/disks-spindown.conf`.

## Packaging

```bash
make rpm   # requires rpmbuild
make deb   # requires dpkg-deb
make clean
```
