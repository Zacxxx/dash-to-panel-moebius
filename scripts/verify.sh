#!/usr/bin/env bash

set -euo pipefail

project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
metadata_file="$project_root/metadata.json"
schema_dir="$project_root/schemas"
fork_uuid="dash-to-panel@moebius.local"
fork_schema="org.gnome.shell.extensions.dash-to-panel-moebius"
install_dir="${XDG_DATA_HOME:-$HOME/.local/share}/gnome-shell/extensions/$fork_uuid"

grep -Fq "\"uuid\": \"$fork_uuid\"" "$metadata_file"
grep -Fq "id=\"$fork_schema\"" \
    "$schema_dir/$fork_schema.gschema.xml"
glib-compile-schemas --strict "$schema_dir"

if [[ -e "$install_dir" ]]; then
    printf 'Refusing verification: fork is already installed at %s\n' \
        "$install_dir" >&2
    exit 1
fi

if gsettings get org.gnome.shell enabled-extensions | grep -Fq "$fork_uuid"; then
    printf 'Refusing verification: fork UUID appears in enabled extensions\n' >&2
    exit 1
fi

printf 'Verified fork identity, schema, and inactive state.\n'
