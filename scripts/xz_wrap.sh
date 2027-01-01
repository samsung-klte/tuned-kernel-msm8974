#!/bin/sh
#
# This is a wrapper for xz to compress the kernel image using appropriate
# compression options depending on the architecture.
#
# Author: Lasse Collin <lasse.collin@tukaani.org>
#
# This file has been put into the public domain.
# You can do whatever you want with this file.
#

BCJ=
LZMA2OPTS=

case $SRCARCH in
	x86)            BCJ=--x86 ;;
	powerpc)        BCJ=--powerpc ;;
	ia64)           BCJ=--ia64; LZMA2OPTS=pb=4 ;;
	arm)            BCJ=--arm ;;
	sparc)          BCJ=--sparc ;;
esac

if [ -n "$LZMA2OPTS" ]; then
	LZMA2OPTS="$LZMA2OPTS,dict=32MiB"
else
	LZMA2OPTS="dict=32MiB"
fi

if [ -x /usr/bin/xz ]; then
	XZ_BIN=/usr/bin/xz
else
	XZ_BIN=xz
fi

exec "$XZ_BIN" --check=crc32 $BCJ --lzma2="$LZMA2OPTS"
