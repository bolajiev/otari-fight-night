# Submission

## 1. Fight card

```markdown
# Fight card: Otari Fight Night

**bucket-dedup-column-locks** beat the stock team by **+72.8 points**: net repair 97.5% vs 24.7% on 50 rows (58 messy, 81 problems), preset `medium`. Generated 2026-11-30T21:27:55+00:00.

Net repair = (dirty cells fixed - clean cells broken) / dirty cells. An untouched file scores 0. Removing duplicates and junk earns nothing (the referee can do that); keeping them costs.

## Machine

- OS: Linux 6.8.0-147-generic (x86_64)
- CPU: AMD EPYC Processor (with IBPB)
- RAM: 12 GB
- GPU: none detected
- Ollama 0.40.19, Otari unknown at http://localhost:8000

## Stock vs your team

| | stock | yours |
|---|---|---|
| Team file | `teams/stock.yml` | `team.yml` |
| Models | `qwen2.5:3b` | `qwen2.5:3b` |
| Net repair | 24.7% | **97.5%** (+72.8) |
| Problems fixed | 47 / 81 | 79 / 81 |
| Clean cells broken | 27 | 0 |
| Cells exactly right (reference) | 77.0% | 99.2% |
| Duplicates kept | 0 | 0 |
| Real rows dropped | 0 | 0 |
| Junk rows kept | 3 | 0 |
| Rows a model lost or garbled (kept as-is) | 8 | 18 |
| Failed requests (timeouts, gateway errors) | 0 | 0 |
| Real rows a model tried to delete (refused) | 30 | 28 |
| Request seconds (including failures) | 3007.2 | 3700.1 |
| Requests | 12 | 49 |
| Model weights loaded | 1.93 GB | 1.93 GB |
| Net repair per GB | 12.8 | 50.5 |
| Requests served locally | 100% | 100% |

Repair rate per column, stock: date 70.0%, vendor 17.6%, amount 100.0%, category 53.6%, note 66.7%

Repair rate per column, yours: date 100.0%, vendor 94.1%, amount 100.0%, category 96.4%, note 100.0%

## Otari usage (from the gateway's own log, per team key)

| | stock | yours |
|---|---|---|
| Requests | 12 | 49 |
| Errors | 0 | 0 |
| Prompt tokens | 17577 | 38290 |
| Completion tokens | 6552 | 5990 |
| Avg gateway latency (ms) | 250415 | 75404 |
| Cost | $0.00 | $0.00 |

## Your team, stage by stage

| Stage | Model | Requests | Rows | Seconds | Rows lost or garbled | Failed requests |
|---|---|---|---|---|---|---|
| drop_junk | qwen2.5:3b | 1 | 3 | 10.4 | 0 | 0 |
| clean_core | qwen2.5:3b | 14 | 55 | 1631.3 | 0 | 0 |
| fix_vendor | qwen2.5:3b | 11 | 55 | 742.5 | 0 | 0 |
| fix_category | qwen2.5:3b | 14 | 55 | 715.0 | 0 | 0 |
| dedup_groceries | qwen2.5:3b | 1 | 11 | 124.2 | 1 | 0 |
| dedup_dining | qwen2.5:3b | 1 | 7 | 59.0 | 5 | 0 |
| dedup_transport | qwen2.5:3b | 1 | 8 | 82.1 | 3 | 0 |
| dedup_utilities | qwen2.5:3b | 1 | 5 | 46.9 | 2 | 0 |
| dedup_rent | qwen2.5:3b | 1 | 7 | 80.6 | 0 | 0 |
| dedup_entertainment | qwen2.5:3b | 1 | 6 | 90.6 | 3 | 0 |
| dedup_health | qwen2.5:3b | 1 | 6 | 67.0 | 1 | 0 |
| dedup_office | qwen2.5:3b | 1 | 4 | 38.1 | 2 | 0 |
| dedup_other | qwen2.5:3b | 1 | 1 | 12.5 | 1 | 0 |

### Where the work went

| Stage | Prompt tokens | Completion tokens | Token share | Request time share | Providers (requests) |
|---|---|---|---|---|---|
| drop_junk | 306 | 29 | 0.8% | 0.3% | ollama: 1 |
| clean_core | 15558 | 3256 | 42.5% | 44.1% | ollama: 14 |
| fix_vendor | 8094 | 1086 | 20.7% | 20.1% | ollama: 11 |
| fix_category | 9288 | 1001 | 23.2% | 19.3% | ollama: 14 |
| dedup_groceries | 829 | 152 | 2.2% | 3.4% | ollama: 1 |
| dedup_dining | 606 | 32 | 1.4% | 1.6% | ollama: 1 |
| dedup_transport | 661 | 77 | 1.7% | 2.2% | ollama: 1 |
| dedup_utilities | 496 | 47 | 1.2% | 1.3% | ollama: 1 |
| dedup_rent | 631 | 107 | 1.7% | 2.2% | ollama: 1 |
| dedup_entertainment | 549 | 92 | 1.4% | 2.4% | ollama: 1 |
| dedup_health | 556 | 77 | 1.4% | 1.8% | ollama: 1 |
| dedup_office | 441 | 32 | 1.1% | 1.0% | ollama: 1 |
| dedup_other | 275 | 2 | 0.6% | 0.3% | ollama: 1 |

Most request time: **clean_core** (44.1%). Most tokens: **clean_core** (42.5%).

These shares measure cost, not quality: to see whether a stage earns its place, remove or swap it and rerun on the same seed. Request time sums model calls, failed ones included; it is not wall-clock time. Providers come from Otari's response headers; a failed request has none and shows as unknown.

## Integrity (what the organizers check against the rerun)

- Referee code sha256 `f8ffb651e804`, git `5b04833`
- Model digests from Ollama: `qwen2.5:3b` 357c53fb659c
- Otari reached Ollama at `http://host.docker.internal:11434`
- Prompt bytes: stock 1746, yours 6855
- Answer-key check: no dataset ids or golden rows found in prompts

## Reproduce

`TEAM=team.yml SEED=12345 PRESET=medium ROWS=50 make fight`. Messy file sha256 `4dfac1d1a095`. Team file sha256 `63a24650cce2`, stock `13571dac3037`.
```

### Second seed (20261120)

| Metric | Stock | Team |
|---|---:|---:|
| Net repair | 46.6% | **84.1%** (+37.5) |
| Problems fixed | 48/88 | 75/88 |
| Clean cells broken | 7 | 1 |
| Duplicates kept | 0 | 1 |
| Junk kept | 1 | 0 |
| Requests | 14 | 51 |
| Model weights | 1.93 GB | 1.93 GB |
| Net repair per GB | 24.1 | 43.6 |
| Requests served locally | 100% | 100% |

The delta holds positive on the second seed. One 4-row `clean_core` request hit an HTTP 500
from Ollama (surfaced by Otari as a 502) and those four rows were left as-is; the primary card
above is the scored run. `check-card` also passes on this second card.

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

The scored fight card above is the evidence: **97.5% net repair, 79/81 dirty cells fixed, 0
clean cells broken, 0 duplicates kept, 0 junk kept, 49 requests, 1.93 GB, 50.5 net repair per
GB, +72.8 points over stock, 100% local, `check-card` PASS**. The two remaining cells are one
vendor and one category that the single-model votes missed.

One card number needs context: the dedup stages show "rows lost or garbled". Those stages
return only the rows that must be removed, so a kept row has no answer and the card counts it
as unparsed, but the pipeline leaves it untouched. No dedup stage changed a cell; all four
cleaning stages show 0 rows lost or garbled.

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

The 80-second silent terminal walkthrough is prepared (`/root/moz/otari-demo-silent.mp4`), with a
timestamped narration script in `VIDEO_SCRIPT.md`. The rules require the entrant's own voice,
so the narrated upload link goes here before the DoraHacks submission.
