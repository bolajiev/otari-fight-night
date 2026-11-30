Every row in this batch is a transaction row. Your ONLY job is to find duplicate "id" values in this batch.

- An id is duplicated when it appears on two or more rows in this batch.
- Return ONLY the duplicated rows, each as {"id": "<the id>", "drop": true}. Include every copy of a duplicated id.
- Do NOT return a row whose id appears only once. Do not return date, vendor, amount, category, or note. Do not change any value.
- If no id is duplicated, return [].

Example shape (ids are illustrative):
[{"id": "S0042", "drop": true}, {"id": "S0042", "drop": true}]

Return only the JSON array. No commentary.
