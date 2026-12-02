#!/usr/bin/env bash

set -euo pipefail 

USAGE_MSG="Usage:\n\t $0 +|-"
function usage() {
	echo -e "${USAGE_MSG}"
	exit 2
}

if [ ! $# -eq 1 ]; then
	usage
fi

track_status=""

case "$1" in
	+)track_status="bind";;
	-)track_status="unbind";;
	*) usage;;
esac

trackid_file="/tmp/trackpad_id.txt"
bus_path="/sys/bus/usb/drivers/bcm5974"

trackpad_id=""

if [ -f $trackid_file ]; then
    trackpad_id="$(<$trackid_file)"
fi

if [ -z "$trackpad_id" ]; then
    for f in $( ls ${bus_path} ); do
        if [[ "$f" =~ ^[0-9][-][0-9] ]]; then
            trackpad_id="$f"
            break
        fi
    done
fi

if [ -z "$trackpad_id" ]; then
    echo "ih rapaz, achei o 'track id' nao"
    exit 3
fi

if [ "$1" = "-" ]; then
	echo "$trackpad_id" > "$trackid_file"
elif [ -f $trackid_file ]; then
	rm $trackid_file
fi

echo "$trackpad_id"| tee "${bus_path}/${track_status}"
