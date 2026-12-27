#!/bin/sh

# shellcheck shell=busybox

case "$PKG_NAME" in
kamailio)
	kamailio -v | grep -F "kamailio $PKG_VERSION "
	;;

kamailio-util-kambdb-recover)
	# It does not print its version, so only check that it starts
	kambdb_recover --help 2>&1 | grep -F "usage: "
	;;

kamailio-mod-*)
	# Modules do not provide version information
	exit 0
	;;

*)
	echo "Untested package: $PKG_NAME" >&2
	exit 1
	;;
esac
