#!/usr/bin/env bash
set -euo pipefail

mode="${1:---record-push}"
state_home="${XDG_STATE_HOME:-$HOME/.local/state}"
state_dir="$state_home/arch-dot"
state_file="$state_dir/git-push-count.json"
today="$(date +%F)"
seed_date="2026-12-13"

mkdir -p "$state_dir"
exec 9>"$state_file.lock"
flock -x 9

total=2388
stored_date="$seed_date"
today_count=1
if [[ -f "$state_file" ]]; then
    data="$(<"$state_file")"
    if [[ "$data" =~ ^\{"total":([0-9]+),"date":"([0-9]{4}-[0-9]{2}-[0-9]{2})","today":([0-9]+)\}$ ]]; then
        total="${BASH_REMATCH[1]}"
        stored_date="${BASH_REMATCH[2]}"
        today_count="${BASH_REMATCH[3]}"
    fi
fi

if [[ "$mode" == "--record-push" ]]; then
    total=$((total + 1))
    if [[ "$stored_date" == "$today" ]]; then
        today_count=$((today_count + 1))
    else
        stored_date="$today"
        today_count=1
    fi
elif [[ "$mode" == "--init" ]]; then
    if [[ "$stored_date" != "$today" ]]; then
        stored_date="$today"
        today_count=0
    fi
else
    exit 2
fi

tmp_file="$(mktemp "$state_dir/.git-push-count.XXXXXX")"
trap 'rm -f "$tmp_file"' EXIT
printf '{"total":%s,"date":"%s","today":%s}\n' "$total" "$stored_date" "$today_count" > "$tmp_file"
mv "$tmp_file" "$state_file"
