#!/bin/bash

cd "$(dirname "$0")"

if [ $# -ne 2 ]; then
	echo "Usage: $0 pcsx2 outdir" >&2
	exit 1
fi

pcsx2="$1"
outdir="$2"
args=()

timeout=
if command -v timeout > /dev/null; then
	timeout="timeout 30"
fi

if [ -n "$CONFIG" ]; then
	args+=(-datapath "$CONFIG")
fi

find */ -name '*.elf' | while IFS='' read -r file; do
	echo "Running $file..."
	dir="$outdir/$(dirname "$file")"
	mkdir -p "$dir"
	$timeout $pcsx2 "${args[@]}" "$file" -exit-on-log "-- TEST END" -vm-logfile "$outdir/tmp.txt"
	awk '/-- TEST BEGIN/,/-- TEST END/' "$outdir/tmp.txt" > "$dir/$(basename "$file" elf)txt"
	rm "$outdir/tmp.txt"
	[ -n "$CLEANUP" ] && $CLEANUP
done

find */ -name '*.irx' | while IFS='' read -r file; do
	echo "Running $file..."
	dir="$outdir/$(dirname "$file")"
	mkdir -p "$dir"
	$timeout $pcsx2 "${args[@]}" irxloader.elf -gameargs "host:$file" -exit-on-log "-- TEST END" -vm-logfile "$outdir/tmp.txt"
	awk '/-- TEST BEGIN/,/-- TEST END/' "$outdir/tmp.txt" > "$dir/$(basename "$file" irx)txt"
	rm "$outdir/tmp.txt"
	[ -n "$CLEANUP" ] && $CLEANUP
done
