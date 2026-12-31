#!/bin/sh

# shellcheck shell=busybox

case "$PKG_NAME" in
yate)
	# The package version is the date of a git snapshot, yate reports
	# its own version
	yate --version | grep -E "^Yate [0-9]"
	;;

yate-*)
	# Modules, scripts and sounds do not provide version information
	exit 0
	;;

*)
	echo "Untested package: $PKG_NAME" >&2
	exit 1
	;;
esac
