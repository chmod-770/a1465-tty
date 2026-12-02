#!/usr/bin/env bash
# codigin para des/habilitar o trackpad
# durante o uso no tmux pode atrapalhar
# obs: esse precisa de sudo pra rodar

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

trackpad_id=""
bus_path="/sys/bus/usb/drivers/bcm5974"

for f in $( ls ${bus_path} ); do
	if [[ "$f" =~ ^[0-9][-][0-9] ]]; then
		trackpad_id="$f"
		break
	fi
done

if [ -z "$trackpad_id" ]; then
	echo "ih rapaz, achei o 'track id' nao"
	exit 3
fi

echo "$trackpad_id"| tee "${bus_path}/${track_status}"
