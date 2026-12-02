#!/usr/bin/env bash
#
# Script para alterar a intensidade da iluminacao do teclado
#

USAGE_MSG="Usage: \n\t $0 - | +"

function usage(){
	echo -e "$USAGE_MSG{}"
	exit 2
}

if [ $# -ne 1 ]; then
	usage
fi

if [ ! -x brightnessctl ]; then 
	echo "brightnessctl esta inacecivel, saido.."
	exit 1
fi

value=""

case "$1" in
	+) value="+51";;
	-) value="51-";;
	*) usage;;
esac

/usr/bin/brightnessctl -d 'smc::kbd_backlight' set "${value}"
