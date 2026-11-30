#!/usr/bin/env bash
# Runs once after the Codespace container is created.
# Every step is non-fatal: a failure here must never abort codespace creation.
set -u

# The workshop configuration connects the Direct lane to the deployed services.
# Never overwrite a .env the participant already edited.
if [ ! -f .env ]; then
  cp .env.workshop .env && echo "Created .env from .env.workshop"
fi

npm ci || echo "npm ci failed; run: npm install"

# The Postman plugin for Claude Code is baked into the image.
# Fallback only: install it if it is missing (e.g. an older image).
if ! claude plugin list 2>/dev/null | grep -q postman; then
  claude plugin marketplace add postmanlabs/postman-plugin \
    && claude plugin install postman@postman \
    || echo "Postman plugin install failed; run: claude plugin marketplace add postmanlabs/postman-plugin && claude plugin install postman@postman"
fi

cat <<'BANNER'

========================================
 Next step: run the command from your workshop page in this terminal.
 It looks like:
      ./start <workshop>
 It connects Claude Code and the Postman CLI.

 Then start the support agent:
      npm run dev
 and open port 4173 from the Ports tab.
========================================
BANNER

exit 0
