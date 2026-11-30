# Video narration script

The silent screen recording is `/root/moz/otari-demo-silent.mp4` (80 s, 1280×1036). It is a
real terminal replay of the saved run: `team.yml`, the four prompts that do the work, the
fight log, the fight card, the stage table, and the integrity section.

Record your own voice over it (or record your own screen with the same walkthrough). Do not use
AI narration; the rules require your voice.

Approximate narration, ~190 words (speak at a normal pace; the video is 80 s):

> This is **bucket-dedup-column-locks**, my entry for the Mozilla Otari Fight Night.
>
> I ran the scored fight on 50 rows, medium preset, seed 12345, on a CPU-only Linux box. One
> local Qwen 2.5 3B model sits behind Otari, and every request goes through it.
>
> The team file has three ideas. First, junk rows are isolated by plain code: the route sends
> empty-id rows to a one-job stage that only marks them drop. A real row can never be deleted
> by a model.
>
> Second, one small-batch pass fixes date, amount, and note; vendor and category are separate
> column-locked votes. The category stage reads the vendor that the vendor stage already
> canonicalised, so it is a lookup, not a guess.
>
> Third, dedup runs last. Duplicates share a vendor, so the vendor route puts each pair in a
> small bucket, and the stage only has to count ids.
>
> The card: 97.5 percent net repair versus 24.7 for stock, plus 72.8 points, zero clean cells
> broken, zero duplicates and zero junk kept, 1.93 gigabytes, 50.5 net repair per gigabyte,
> 100 percent local, and the answer-key check is clean.
>
> The two remaining cells are one vendor and one category. Every model call in the card was
> served locally by Ollama through Otari.

## Mux your voice

Record a voice track, then:

```bash
ffmpeg -i /root/moz/otari-demo-silent.mp4 -i voice.m4a \
  -c:v copy -c:a aac -shortest /root/moz/otari-demo-final.mp4
```

Upload the final MP4 to YouTube (unlisted is fine) or DoraHacks, and put the link in
`SUBMISSION.md` section 4 and in the DoraHacks form.
