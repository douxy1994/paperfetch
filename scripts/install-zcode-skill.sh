#!/usr/bin/env bash
# Install the static paper-fetch skill for ZCode.
#
# Usage:
#   ./scripts/install-zcode-skill.sh              # user-scope skill (~/.zcode/skills/...)
#   ./scripts/install-zcode-skill.sh --project    # project-scope skill (./.zcode/skills/...)
#   ./scripts/install-zcode-skill.sh --check        # read-only drift check
#   ./scripts/install-zcode-skill.sh --uninstall  # remove the installed skill entry
#
# Override the global ZCode config directory with ZCODE_HOME
# (defaults to ~/.zcode).

set -euo pipefail

# shellcheck disable=SC1091
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_skill_install_common.sh"

PF_HOST="zcode"
PF_RESTART_NAME="ZCode"
pf_skill_main "$@"
