#!/data/data/com.termux/files/usr/bin/bash
# Install (or update) BioSync MIDI and open it in the phone's browser.
# BioSync MIDI turns biometric signals into music and real .mid files: https://github.com/jonnyrnr/BioSyncMidi
set -e
APP="$HOME/BioSyncMidi"
PORT="${PORT:-8088}"
command -v git >/dev/null || pkg install -y git
command -v python >/dev/null || pkg install -y python
if [ -d "$APP/.git" ]; then git -C "$APP" pull --ff-only; else git clone --depth 1 https://github.com/jonnyrnr/BioSyncMidi.git "$APP"; fi
cd "$APP"
python -m http.server "$PORT" >/dev/null 2>&1 &
SERVER=$!
trap 'kill $SERVER 2>/dev/null' EXIT
sleep 1
URL="http://localhost:$PORT/"
echo "🎛️  BioSync MIDI running at $URL  (Ctrl+C to stop)"
command -v termux-open-url >/dev/null && termux-open-url "$URL" || echo "Open $URL in your browser"
wait $SERVER
