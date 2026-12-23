#!/usr/bin/env bash
# Install every plugin the marketplace lists, the way a user would, and fail if one doesn't arrive.
#
#   assets/src/check-installs.sh
#
# It adds this checkout as a marketplace in a throwaway Claude Code config folder, so your own plugins and settings
# aren't touched. Each plugin is then fetched from its own repository. An entry fails when its repository can't be
# fetched, or when the plugin's own manifest uses another name: the commands would then start with that other name.
# Needs claude, git and jq. Bash 3.2 compatible.
set -u

root=$(cd "$(dirname "$0")/../.." && pwd) || exit 1
CLAUDE_CONFIG_DIR=$(mktemp -d) || exit 1
export CLAUDE_CONFIG_DIR
export CLAUDE_CODE_PLUGIN_PREFER_HTTPS=1
trap 'rm -rf "$CLAUDE_CONFIG_DIR"' EXIT

catalog=$root/.claude-plugin/marketplace.json
market=$(jq -er .name "$catalog") || exit 1
names=$(jq -er '.plugins[].name' "$catalog") || exit 1
claude plugin marketplace add "$root" || exit 1

failed=0
for name in $names; do
  if ! claude plugin install "$name@$market"; then
    echo "FAIL $name: did not install"
    failed=1
    continue
  fi
  path=$(jq -r --arg id "$name@$market" '.plugins[$id][0].installPath // empty' \
    "$CLAUDE_CONFIG_DIR/plugins/installed_plugins.json")
  manifest=$path/.claude-plugin/plugin.json
  own=$(jq -r '.name // empty' "$manifest")
  if [ "$own" != "$name" ]; then
    echo "FAIL $name: its plugin.json is named '$own'"
    failed=1
    continue
  fi
  echo "ok   $name $(jq -r '.version // "(no version)"' "$manifest")"
done
exit "$failed"
