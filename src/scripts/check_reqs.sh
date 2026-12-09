#!/usr/bin/env bash

TOOL="xcodebuild"

if ! [ -x "$(command -v $TOOL)" ]; then
  echo 'Tool $TOOL was not found. Please install Xcode from the Mac App Store.' >&2
  exit 1
fi

"$TOOL" -version >/dev/null 2> >(sed 's/^/stderr: /')
