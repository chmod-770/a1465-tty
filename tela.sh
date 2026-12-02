#!/usr/bin/env bash

set -euo pipefail

USAGE_MSG="Usage:\n\t$0 [ + | - ] | [ -12% | +34% ]"

function usage() {
	echo -e "${USAGE_MSG}"
	exit 2
}

if [ $# -ne 1 ]; then
	usage
fi

value=""

case "$1" in 
	+) value="+3";;
	-) value="3-";;
	*) usage;;
esac


/usr/bin/brightnessctl set "${value}"

