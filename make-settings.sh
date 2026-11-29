#!/bin/sh
# make-settings.sh [real|twin]: pack personal/ into run/settings-<kind>.tgz (Mac only, never committed).
# real: the admin alert channel is read from batsignal's netmon.conf now (it is never stored in a file here);
# twin: alerts go to /root/alerts.log (the twin never reaches the family, D86).
# Flash: scp run/settings-real.tgz image root@NAS:/tmp/ && ssh root@NAS sysupgrade -f /tmp/settings-real.tgz /tmp/image
set -e
cd "$(dirname "$0")"; kind=${1:-real}; mkdir -p run; chmod 700 run
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
cp -R personal/etc "$t/"
case $kind in
real)
	u=$(ssh batsignal '. /etc/netmon/netmon.conf; echo "$NTFY_URL/$NTFY_TOPIC_ADMIN"')
	case $u in https://*/?*) ;; *) echo "could not read the alert channel from batsignal"; exit 1 ;; esac
	printf '#!/bin/sh\nuci set nas.nas.ntfy_url=%s\nuci commit nas\nexit 0\n' "'$u'" > "$t/etc/uci-defaults/99-zzz-alert" ;;
twin)
	printf '#!/bin/sh\nuci set nas.nas.alert_file=/root/alerts.log\nuci commit nas\nexit 0\n' > "$t/etc/uci-defaults/99-zzz-alert" ;;
*) echo "usage: $0 [real|twin]"; exit 1 ;;
esac
chmod 755 "$t"/etc/uci-defaults/*
COPYFILE_DISABLE=1 tar -C "$t" --uid 0 --gid 0 -czf "run/settings-$kind.tgz" etc
chmod 600 "run/settings-$kind.tgz"
tar tzf "run/settings-$kind.tgz"
