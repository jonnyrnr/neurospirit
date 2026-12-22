# NeuroSpirit Cyberdeck (Termux bootstrap)

One-command setup that turns an Android phone running **Termux** into a portable Linux "cyberdeck" for the NeuroSpirit EEG-to-MIDI music project: installs an Alpine Linux container (proot-distro), Termux:X11 for a graphical desktop, PulseAudio for sound, and an SSH key.

## Usage

```bash
pkg install git -y
git clone https://github.com/jonnyrnr/neurospirit.git && cd neurospirit
./install                 # runs bootstrap/install.sh
~/start-neurodeck.sh      # or scripts/start.sh: X11 + PulseAudio + Alpine shell
scripts/sync.sh           # commit & push local changes
```

## What it installs

`x11-repo`, `termux-x11-nightly`, `pulseaudio`, `proot-distro` (Alpine), `git`, `curl`, `wget`; generates `~/.ssh/id_ed25519` if missing.

## Status

Bootstrap scripts pass `bash -n`. Fixed: `termux-x11-nightly` needs the `x11-repo` package first; `./install` now works from any directory; removed a broken submodule entry and a duplicate of the SonicScape Media website (it lives in `sonicScapeMedia`).

**Next steps:** the EEG → MIDI app itself — see `BioSyncMidi` for the working browser version; this repo could install and launch it.

## License

MIT — see [LICENSE](LICENSE).
