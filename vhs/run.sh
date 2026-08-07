#!/usr/bin/env bash

set -e

for tape in *.tape; do
  if [ -f "$tape" ]; then
    echo "Processing $tape..."
    vhs "$tape"
  fi
done
