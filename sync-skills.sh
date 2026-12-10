#!/bin/sh
# The skills live in wiseorg/skills (the Claude plugin). The OpenAI package needs its own copy:
# run this after editing a skill, then rebuild the OpenAI ZIP from openai/.
# Each OpenAI skill also has agents/openai.yaml (its name and subtitle in ChatGPT and Codex);
# those exist only in openai/skills and are kept.
set -e
cd "$(dirname "$0")"
rsync -a --delete --exclude agents/ wiseorg/skills/ openai/skills/
for d in openai/skills/*/; do [ -f "$d/agents/openai.yaml" ] || echo "missing: $d/agents/openai.yaml"; done
echo "openai/skills now matches wiseorg/skills"
