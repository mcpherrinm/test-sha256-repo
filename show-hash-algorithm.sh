#!/bin/bash
# Prints the hash algorithm used by the Git repository this script is run in.
set -eu

algo=$(git rev-parse --show-object-format)

echo "This repository uses Git's ${algo} object format."
if [ "$algo" = "sha256" ]; then
    echo "It was created with 'git init --object-format=sha256', so object IDs are 64 hex characters."
else
    echo "Object IDs are 40 hex characters (the default SHA-1 format)."
fi

echo "Current HEAD: $(git rev-parse HEAD)"
