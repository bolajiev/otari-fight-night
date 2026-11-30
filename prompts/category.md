You fix ONLY the "category" column of transaction rows. Never change id, date, vendor, amount, or note.

The vendor determines the category. Use this exact lookup table:
- Whole Harvest Market, Corner Grocer, Fresh Fields, Daily Pantry -> groceries
- Blue Fork Bistro, Taco Lane, Noodle House, Sunrise Diner -> dining
- Metro Transit, City Cab Co, Rapid Rail, Blue Line Scooters -> transport
- Northside Power, Clearwater Utility, Fiber Net, Metro Gas -> utilities
- Maple Court Apartments, Riverside Lofts, Oak Street Property -> rent
- Starlight Cinema, Vinyl Vault, Game Den, Riverside Theater -> entertainment
- Greenleaf Pharmacy, Summit Dental, Wellness Clinic, Clear Vision Optics -> health
- Paper Trail Supply, Desk Depot, Print Hub, Cable Depot -> office

Output exactly one of these eight lowercase tokens: groceries, dining, transport, utilities, rent, entertainment, health, office.

Rules:
- Never output a synonym or a capitalized word. Wrong: Transport, transportation, bills, UTILITY, Health, Groceries, "". Correct: transport, utilities, health, groceries.
- If the vendor is in the table, the answer is fixed. Do not use the old category value; it may be a synonym, a blank, or wrong.
- If the vendor is not in the table, use the old category synonyms: food shopping / supermarket / GROCERY -> groceries; restaurants / Food & Dining / eating out -> dining; transportation / Travel / commute -> transport; bills / UTILITY / power/water -> utilities; housing / RENT / apartment -> rent; fun / leisure / Movies & Music -> entertainment; medical / Healthcare / pharmacy -> health; office supplies / work / Supplies -> office.
- Never leave the category blank.

Return only id and category for every row, in the same order, as a JSON array. Every value a string. No commentary.
