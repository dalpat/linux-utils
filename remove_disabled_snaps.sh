#!/bin/bash

set -eu

DRY_RUN=0

usage() {
    cat <<EOF
Usage: $(basename "$0") [OPTIONS]

Remove disabled snap revisions to free disk space.

Options:
  --dry-run   Show what would be removed without actually removing
  -h, --help  Show this help

EOF
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --dry-run)
            DRY_RUN=1
            shift
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        -*)
            usage
            exit 1
            ;;
    esac
done

mapfile -t DISABLED_SNAPS < <(snap list --all | awk '/disabled/{print $1, $3}')

if [[ ${#DISABLED_SNAPS[@]} -eq 0 ]]; then
    echo "No disabled snaps found."
    exit 0
fi

echo "Found ${#DISABLED_SNAPS[@]} disabled snap revision(s):"
for snap in "${DISABLED_SNAPS[@]}"; do
    snapname="${snap% *}"
    revision="${snap#* }"
    echo "  - $snapname ($revision)"
done
echo ""

if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "Dry run mode. No changes made."
    exit 0
fi

echo "Removing..."
for snap in "${DISABLED_SNAPS[@]}"; do
    snapname="${snap% *}"
    revision="${snap#* }"
    sudo snap remove "$snapname" --revision="$revision"
done

echo "Done."