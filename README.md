# Remove Disabled Snaps

Removes disabled snap revisions from your system to free up disk space.

## Installation

```bash
# Clone the repository
git clone https://github.com/dalpat/linux-utils.git
cd linux-utils

# Make executable
chmod +x remove_disabled_snaps.sh
```

## Usage

```bash
# Run (requires sudo)
./remove_disabled_snaps.sh

# Preview what would be removed
./remove_disabled_snaps.sh --dry-run

# Show help
./remove_disabled_snaps.sh --help
```

## Global Installation (optional)

To use from anywhere without `./` prefix:

```bash
sudo cp remove_disabled_snaps.sh /usr/local/bin/remove-disabled-snaps

# Then run anywhere
remove-disabled-snaps
remove-disabled-snaps --dry-run
```

Requires `sudo` privileges when running.

## Requirements

- Snap package manager
- `awk` command
- `mapfile` (bash built-in)

## What it does

Lists all snaps with disabled revisions and removes them using `snap remove --revision`.