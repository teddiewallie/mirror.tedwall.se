#!/bin/bash

RSYNC=/usr/bin/rsync
MIRROR=rsync://mirror.accum.se/mirror/archlinux/

OPTIONS=-"rtlvH --exclude-from=/exclude.txt --delete-excluded --delete-after --delay-updates --safe-links"

mkdir /mnt/mirror/archlinux

while true; do
	$RSYNC $OPTIONS $MIRROR /mnt/mirror/archlinux
	date > __last_sync
	sleep 46m
done

