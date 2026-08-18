# Apple Calendar Integration for illogical-impulse Hyprland

Synchronizes Apple Calendar via CalDAV using `vdirsyncer` and `khal`, integrates with illogical-impulse desktop widgets, and triggers silent desktop notifications 15 minutes prior to event start times.

## Prerequisites

```bash
sudo pacman -S vdirsyncer khal libnotify
```

## Setup Instructions

1. Copy `vdirsyncer/config.example` to `~/.config/vdirsyncer/config` and add your Apple ID app-specific password.
2. Run `vdirsyncer discover` and `vdirsyncer sync`.
3. Copy `khal/config` to `~/.config/khal/config`.
4. Copy `scripts/calendar-notify.sh` to `~/.config/hypr/scripts/calendar-notify.sh` and make it executable (`chmod +x ~/.config/hypr/scripts/calendar-notify.sh`).
5. Copy unit files from `systemd/` to `~/.config/systemd/user/`.
6. Enable timers:
   ```bash
   systemctl --user daemon-reload
   systemctl --user enable --now vdirsyncer.timer calendar-notify.timer
   ```
