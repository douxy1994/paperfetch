#!/usr/bin/env bash
# Install the static paper-fetch skill for Hermes Agent.
#
# Usage:
#   ./scripts/install-hermes-skill.sh              # user-scope skill (~/.hermes/skills/...)
#   ./scripts/install-hermes-skill.sh --project    # project-scope skill (./.hermes/skills/...)
#   ./scripts/install-hermes-skill.sh --check        # read-only drift check
#   ./scripts/install-hermes-skill.sh --uninstall  # remove the installed skill entry
#
# Override the global Hermes config directory with HERMES_HOME
# (defaults to ~/.hermes).

set -euo pipefail

# shellcheck disable=SC1091
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_skill_install_common.sh"

PF_HOST="hermes"
PF_RESTART_NAME="Hermes Agent"
pf_skill_main "$@"
