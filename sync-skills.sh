#!/bin/sh
# The skills live in wiseorg/skills (the Claude plugin). The OpenAI package needs its own copy:
# run this after editing a skill, then rebuild the OpenAI ZIP from openai/.
set -e
cd "$(dirname "$0")"
rm -rf openai/skills && cp -R wiseorg/skills openai/skills
echo "openai/skills now matches wiseorg/skills"
