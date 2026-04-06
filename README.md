# Remove Disabled Snaps

Removes disabled snap revisions from your system to free up disk space.

## Usage

```bash
# Remove disabled snaps
./remove_disabled_snaps.sh

# Preview what would be removed (dry run)
./remove_disabled_snaps.sh --dry-run
```

Requires `sudo` privileges.

## Requirements

- Snap package manager
- `awk` command
- `mapfile` (bash built-in)

## What it does

Lists all snaps with disabled revisions and removes them using `snap remove --revision`.