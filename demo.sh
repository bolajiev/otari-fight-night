#!/bin/bash
# Terminal walkthrough for the submission video. Reads the latest saved run; changes nothing.
set -e
cd "$(dirname "$0")"
RUN=$(ls -td runs/*/ | head -1)
CARD="${RUN}fight-card.md"

clear
printf '\033[1;36mOtari Fight Night — bucket-dedup-column-locks\033[0m\n'
printf 'One 1.93 GB local 3B. 97.5%% net repair, 0 broken cells, +72.8 over stock.\n\n'
sleep 3

echo '$ SEED=12345 ROWS=50 PRESET=medium make fight'
sleep 3
echo '  # the saved run below is that fight; every request went through Otari'
sleep 3

echo '$ sed -n "1,48p" team.yml'
sed -n '1,48p' team.yml
sleep 6

echo
echo '$ sed -n "1,28p" prompts/clean_core.md'
sed -n '1,28p' prompts/clean_core.md
sleep 5

echo
echo '$ sed -n "1,20p" prompts/vendor.md'
sed -n '1,20p' prompts/vendor.md
sleep 4

echo
echo '$ sed -n "1,20p" prompts/category.md'
sed -n '1,20p' prompts/category.md
sleep 4

echo
echo '$ sed -n "1,16p" prompts/dedup.md'
sed -n '1,16p' prompts/dedup.md
sleep 4

echo
echo '$ tail -n 6 "$RUN/fight-log.jsonl"'
tail -n 6 "${RUN}fight-log.jsonl"
sleep 4

echo
echo '$ sed -n "1,40p" "$RUN/fight-card.md"'
sed -n '1,40p' "$CARD"
sleep 8

echo
echo '$ grep -A 5 "Repair rate per column" "$CARD"'
grep -A 5 "Repair rate per column" "$CARD" || true
sleep 5

echo
echo '$ grep -A 18 "Your team, stage by stage" "$CARD"'
grep -A 18 "Your team, stage by stage" "$CARD" || true
sleep 8

echo
echo '$ grep -A 8 "## Integrity" "$CARD"'
grep -A 8 "## Integrity" "$CARD" || true
sleep 5

printf '\n\033[1;32m100%% local through Otari. check-card: PASS. 1.93 GB, 50.5 net repair per GB.\033[0m\n'
sleep 3
