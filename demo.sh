#!/bin/bash
# Terminal walkthrough for the submission video. Reads the latest saved run; changes nothing.
set -e
cd "$(dirname "$0")"
RUN=$(ls -td runs/*/ | head -1)
CARD="${RUN}fight-card.md"

clear
printf '\033[1;36mOtari Fight Night — bucket-dedup-column-locks\033[0m\n'
printf 'One 1.93 GB local model, six cleaning stages, one deterministic dedup route.\n\n'
sleep 2

echo '$ cat team.yml'
sed -n '1,62p' team.yml
sleep 4

echo
echo '$ cat prompts/date.md'
sed -n '1,24p' prompts/date.md
sleep 3

echo
echo '$ cat prompts/vendor.md'
sed -n '1,22p' prompts/vendor.md
sleep 3

echo
echo '$ cat prompts/category.md'
sed -n '1,22p' prompts/category.md
sleep 3

echo
echo '$ tail -n 6 "$RUN/fight-log.jsonl"'
tail -n 6 "${RUN}fight-log.jsonl"
sleep 3

echo
echo '$ sed -n "1,40p" "$RUN/fight-card.md"'
sed -n '1,40p' "$CARD"
sleep 5

echo
echo '$ grep -A 5 "Repair rate per column" "$CARD"'
grep -A 5 "Repair rate per column" "$CARD" || true
sleep 4

echo
echo '$ grep -A 18 "Your team, stage by stage" "$CARD"'
grep -A 18 "Your team, stage by stage" "$CARD" || true
sleep 5

echo
echo '$ grep -A 8 "## Integrity" "$CARD"'
grep -A 8 "## Integrity" "$CARD" || true
sleep 4

printf '\n\033[1;32mServed locally: 100%%. Stock and team on the same file, same machine.\033[0m\n'
sleep 2
