Every row in this batch is a transaction row. Your ONLY job is to flag duplicate "id" values in this batch.

Return EVERY row, in the same order, in exactly one of these two shapes:
{"id": "<the id>", "drop": true}   when the id appears two or more times in this batch
{"id": "<the id>", "drop": false}  when the id appears only once in this batch

Do not return any key other than id and drop. Do not change any value. If no id is duplicated, return every row with "drop": false.

Example shape (ids are illustrative):
[{"id": "S0042", "drop": true}, {"id": "S0042", "drop": true}, {"id": "S0043", "drop": false}]

Return only the JSON array. No commentary.
