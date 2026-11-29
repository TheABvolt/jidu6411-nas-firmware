#!/bin/sh
# Build the 6411's settings archive on the Mac from personal/ (never committed). Flash with:
#   scp settings.tgz image.bin root@NAS:/tmp/ && ssh root@NAS sysupgrade -f /tmp/settings.tgz /tmp/image.bin
cd "$(dirname "$0")" && mkdir -p run
COPYFILE_DISABLE=1 tar -C personal --owner=0 --group=0 -czf run/settings.tgz etc 2>/dev/null ||
COPYFILE_DISABLE=1 tar -C personal -czf run/settings.tgz etc
tar tzvf run/settings.tgz
