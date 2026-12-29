#!/bin/sh

# shellcheck shell=busybox

case "$PKG_NAME" in
gsm-utils)
	# The tools print only 1.10, without the date of the snapshot
	for tool in gsmctl gsmpb gsmsendsms gsmsmsd gsmsmsstore; do
		"$tool" --version 2>&1 | grep -F "$tool: version ${PKG_VERSION%.*} " || exit 1
	done
	;;
gsmlib)
	# Library only, no executable to check
	exit 0
	;;
*)
	echo "Untested package: $PKG_NAME" >&2
	exit 1
	;;
esac
