#!/usr/bin/env bash

set -euo pipefail

USAGE_MSG="Usage: \n\t $0 - | +"

function usage(){
	echo -e "$USAGE_MSG{}"
	exit 2
}

if [ $# -ne 1 ]; then
	usage
fi

case "$1" in
	+) brightnessctl -d 'smc::kbd_backlight' set "+51";;
	-) brightnessctl -d 'smc::kbd_backlight' set "51-";;
	*) usage;;
esac
