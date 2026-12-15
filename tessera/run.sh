#!/bin/sh
set -eu

OPTIONS_FILE=/data/options.json
PASSWORD=""
if [ -f "$OPTIONS_FILE" ]; then
  PASSWORD=$(python3 -c 'import json; print(json.load(open("/data/options.json")).get("password",""))')
fi

export CRATE_LAN=1
export CRATE_NO_BROWSER=1
if [ -n "$PASSWORD" ]; then
  export CRATE_PASSWORD="$PASSWORD"
fi

exec /usr/local/bin/tessera
