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
