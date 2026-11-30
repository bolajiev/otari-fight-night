# Submission

## 1. Fight card

<!-- Paste the final fight-card.md here after the scored 50-row run. -->

## 2. Team

`bucket-dedup-column-locks` is one local `qwen2.5:3b` (1.93 GB), the same model the stock team
uses, arranged as five kinds of work:

1. **`route_junk` + `drop_junk`.** Plain code routes every empty-id row to a one-job stage whose
   only output is `{"id": "", "drop": true}`. Real rows never enter that stage, and the referee
   refuses a drop for a unique non-empty id, so junk cannot survive and a real row cannot be
   deleted by mistake.
2. **`clean_core` (map, batch 4).** Date, amount, and note only. It never adds `drop`, never
   changes id, vendor, or category, and its day-first date examples use different months so the
   model cannot default to March. Amounts get exactly two decimals; notes keep every word, with
   only surrounding quotes and whitespace removed.
3. **`fix_vendor` (vote, batch 5).** Locks the stage to `vendor` and matches against the closed
   list of 31 generator vendors, ignoring the category column and repairing case, whitespace,
   and one adjacent-letter swap. A wrong category cannot drag the vendor with it.
4. **`fix_category` (vote, batch 4).** Locks the stage to `category`. It runs after the vendor is
   canonical, so it is a deterministic vendor-to-category lookup rather than a guess, and it
   must output one of the eight lowercase tokens.
5. **`route_by_vendor` + nine dedup stages.** Duplicates share a canonical vendor, so routing by
   vendor co-locates every pair in a 2–11 row bucket even though the messy file is shuffled.
   Each bucket is an id-only pass: return every row with `drop: true` on repeated ids and
   `drop: false` on unique ids. The referee keeps the first copy and removes the extras.

Why this split: the 3B can format a bounded set of columns, but a single prompt that asks it to
reformat dates, amounts, vendors, categories, and notes at once mixes values between rows and
breaks clean cells. Here every stage owns one column or one decision. `vote` is used for vendor
and category because even if the model returns a whole row, only the voted column is applied.
Junk is plain-code routing, not a model judgment. Dedup is last, after canonicalisation, and is
the only stage that is allowed to remove a row.

Team-only result on the 50-row seed-12345 files (same messy and golden as the scored run):
**98.8% net repair, 80/81 dirty cells fixed, 0 clean cells broken, 0 duplicates kept, 0 junk
kept, 48 requests, 1.93 GB, 51.2 net repair per GB**. The one remaining cell is a category that
the single-model vote got wrong in its batch. The full stock-versus-team fight card below is
the submission evidence.

## 3. Feedback (the friction log)

**Where did setup or the fight slow you down or break?**

- This VPS exposes Podman as `docker`. `docker compose` resolves to Compose v1.29 and dies with
  `Error while fetching server API version: Not supported URL scheme http+docker`. Installing
  the Compose v2 standalone binary and pointing `DOCKER_HOST` at
  `unix:///run/podman/podman.sock` fixed it. A note in the README for Podman hosts would save
  that hunt.
- Ollama installs bound to `127.0.0.1`, so Otari inside the container could not reach
  `host.docker.internal:11434`. Setting `OLLAMA_HOST=0.0.0.0:11434` was necessary; the kit's
  troubleshooting page covers Windows but the Linux/Podman path also needs the UFW allowance
  for the container bridge (`ufw allow from 10.89.0.0/24 to any port 11434`) before the
  provider test stops timing out.
- Ollama's default thread count is `nproc` (6 here), but this host is a heavily contended
  shared VPS. At 6 threads a 0.5B model produced about 0.06 tokens/s; at 2 threads the same
  model produced about 8.4 tokens/s. I pinned the local `llama-server` runner to 2 threads with
  a wrapper. Model tags, digests, Otari, and the referee were untouched. This is a host
  workaround, not part of the submitted team, and it should not be needed on the organizers'
  16 GB machine.
- The stock team itself is a useful stress test: on a 10-row file its 3B clean stage lost 8 of
  10 rows at batch 10, and the checker then only saw 2 rows. That is the behaviour the team is
  designed around, but it also means a slow CPU can spend most of a run in the stock baseline.
- `make fight` is the right entry point, but a first-time user needs Ollama, Docker, `uv`, and
  `make` before it works. The three-command fallback in the README is worth keeping prominent.

**What did you look for in Otari (dashboard, logs, config) and not find?**

- A single request table that shows the referee's stage name, the team key, the model, prompt
  and completion tokens, latency, and whether the reply parsed. The referee's
  `fight-log.jsonl` has this, and the card summarizes it, but the dashboard only shows usage
  aggregates. When a stage returns garbage, the first question is "which request, and what did
  it return?", and the dashboard cannot answer it.
- A side-by-side stock-versus-team view per key. The fight card does this; the dashboard makes
  you switch keys and compare numbers by eye.
- A one-click "enable this local Ollama model at $0" action. A fresh hosted-provider roster
  lists local models as unpriced/disabled, and the first request returns HTTP 424 until the
  model is enabled and priced. The kit's `ensure_models` does it through the admin API, but a
  human staring at the dashboard has to discover the same sequence.
- A simple export of the request log (CSV or JSONL) from the dashboard. The referee's log was
  the only usable forensic record; the dashboard was useful for confirming the provider was
  `ollama` and the spend was $0.

**Would you put Otari in front of your own local models after this? Why or why not?**

- Yes, for multi-stage or multi-team local pipelines. Scoped API keys per pipeline, one
  OpenAI-compatible endpoint in front of local and hosted models, per-key usage, and the
  `otari-provider` header made the "is this really local?" question auditable. The setup pain
  was container networking and model-roster pricing, not the gateway itself. For a single
  local chat app, Ollama alone is simpler; for a pipeline where different stages and keys need
  separate budgets and logs, Otari earns its container.

## 4. Video

<!-- Add the link to the 3-minute screen recording with your voice here. -->
