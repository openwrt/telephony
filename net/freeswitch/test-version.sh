#!/bin/sh

# shellcheck shell=busybox

case "$PKG_NAME" in
freeswitch)
	freeswitch -version | grep -F "FreeSWITCH version: $PKG_VERSION-"
	;;
freeswitch-*)
	# The tools print only their usage, the rest has no executable
	exit 0
	;;
*)
	echo "Untested package: $PKG_NAME" >&2
	exit 1
	;;
esac
