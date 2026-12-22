<div align="center">
<img src="docs/banner.svg" alt="NeuroSpirit Cyberdeck" width="100%">

<a href="https://jonnyrnr.github.io/neurospirit/"><img alt="demo live" src="https://img.shields.io/badge/demo-live-a855f7?style=for-the-badge&logo=githubpages&logoColor=fff"></a>
<a href="https://github.com/jonnyrnr/neurospirit/actions"><img alt="deploy" src="https://img.shields.io/github/actions/workflow/status/jonnyrnr/neurospirit/pages.yml?style=for-the-badge&label=build"></a>
<a href="LICENSE"><img alt="license MIT" src="https://img.shields.io/badge/license-MIT-22c55e?style=for-the-badge"></a>

<img alt="Termux" src="https://img.shields.io/badge/Termux-3DDC84?style=flat-square&logo=android&logoColor=000">
<img alt="Bash" src="https://img.shields.io/badge/Bash-4EAA25?style=flat-square&logo=gnubash&logoColor=fff">
<img alt="Alpine Linux" src="https://img.shields.io/badge/Alpine_Linux-0D597F?style=flat-square&logo=alpinelinux&logoColor=fff">
<img alt="Android" src="https://img.shields.io/badge/Android-3DDC84?style=flat-square&logo=android&logoColor=000">

### One command turns an Android phone into a portable Linux "cyberdeck" for EEG-to-MIDI music, then runs BioSync MIDI on it.

**[▶ Open the live app](https://jonnyrnr.github.io/neurospirit/)** · project page

</div>

## ✨ Features

- **One-line bootstrap**: x11-repo, Termux:X11, PulseAudio, proot-distro, openssh, python
- **Alpine Linux container** via `proot-distro` with shared `/tmp`
- **Launcher** `~/start-neurodeck.sh`: X11 display + audio server + Alpine shell
- **SSH key** generated if missing (ed25519) for PC ↔ phone sync
- **BioSync MIDI on the phone**: `scripts/biosync.sh` installs the biometric-to-MIDI app and opens it in the browser
- `scripts/sync.sh` to commit and push your changes

## 🧠 How it works

```mermaid
flowchart LR
  G[get.sh] --> B[bootstrap/install.sh<br/>pkg + proot-distro alpine + ssh key]
  B --> L[~/start-neurodeck.sh]
  L --> X[Termux:X11 :0] & P[PulseAudio] & A[Alpine shell]
  S[scripts/biosync.sh] --> BS[BioSync MIDI<br/>python http.server → browser]
```

```text
get.sh                 one-line remote installer
install                local entry point (runs bootstrap/install.sh)
bootstrap/install.sh   packages, Alpine container, launcher, SSH key
scripts/start.sh       start X11 + PulseAudio + Alpine
scripts/biosync.sh     install & open BioSync MIDI on the phone
scripts/sync.sh        commit & push
```

## 🚀 Run it

In Termux:
```bash
curl -fsSL https://raw.githubusercontent.com/jonnyrnr/neurospirit/main/get.sh | bash
~/start-neurodeck.sh                       # desktop: X11 + audio + Alpine
bash ~/neurospirit/scripts/biosync.sh      # biometric → MIDI app in the browser
```
Or clone and run `./install`.

## 🗺️ Roadmap

- [ ] Read a real EEG/pulse sensor (Muse via BLE, ESP32 via USB-serial) and stream it to BioSync MIDI
- [ ] XFCE desktop preset inside Alpine
- [ ] Audio routing to a USB interface

## 📄 License

MIT © Jonathan Wiese ([@jonnyrnr](https://github.com/jonnyrnr)). See [LICENSE](LICENSE).
