#!/bin/bash
# Starts the server and starts it again when it restarts by itself (server.json, autoRestartHours) or was ended by an error.
# To end it: ./stop-server.sh, Ctrl+C here, "systemctl stop", or type /stop in the chat as an admin. The world is saved each time.
cd "$(dirname "$(readlink -f "$0")")" || exit 1
HERE="$PWD"; GAME="$HERE/../MDZ+Server"; [ -x "$GAME" ] || chmod +x "$GAME" 2>/dev/null
[ -f "$GAME" ] || { echo "MDZ+Server is missing: unpack the whole zip."; exit 1; }
ENDING=0; end() { ENDING=1; echo "$(date '+%F %T') Ending: the players are told and the world is saved (about 15 seconds)."; echo stop > "$HERE/stop.txt"; }
trap end INT TERM HUP
while :; do
  echo "$(date '+%F %T') The server starts. See log.txt and status.json."
  [ -f log.txt ] && mv -f log.txt log-before.txt
  # a session of its own: Ctrl+C reaches only this script, which then ends the server in the right way
  setsid "$GAME" -batchmode -nographics -mdzServer "$HERE/server.json" -logFile "$HERE/log.txt" > /dev/null 2>&1 < /dev/null &
  PID=$!; CODE=0
  while kill -0 $PID 2>/dev/null; do wait $PID; CODE=$?; done
  [ $CODE = 0 ] && break
  [ $CODE = 1 ] && { echo "The server could not start. The end of log.txt:"; tail -n 15 log.txt; exit 1; }
  [ $ENDING = 1 ] && break
  sleep 5
done
echo "$(date '+%F %T') The server has ended."
