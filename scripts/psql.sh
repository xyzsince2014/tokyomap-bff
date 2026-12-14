#!/bin/zsh

set -euo pipefail

cd "$(dirname "$0")/.."

docker exec -it tokyomap-postgres psql -U postgres -d tokyomap
