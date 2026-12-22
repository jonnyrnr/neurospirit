#!/data/data/com.termux/files/usr/bin/bash
# One-line install (in Termux):
#   curl -fsSL https://raw.githubusercontent.com/jonnyrnr/neurospirit/main/get.sh | bash
set -e
pkg install -y git
DEST="$HOME/neurospirit"
if [ -d "$DEST/.git" ]; then git -C "$DEST" pull --ff-only; else git clone https://github.com/jonnyrnr/neurospirit.git "$DEST"; fi
bash "$DEST/bootstrap/install.sh"
echo "Next: ~/start-neurodeck.sh   (desktop)   ·   bash ~/neurospirit/scripts/biosync.sh   (BioSync MIDI app)"
