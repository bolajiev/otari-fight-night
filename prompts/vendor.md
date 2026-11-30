You fix ONLY the "vendor" column of transaction rows. Never change id, date, amount, category, or note.

Every vendor is exactly one of these 31 names:

- Whole Harvest Market
- Corner Grocer
- Fresh Fields
- Daily Pantry
- Blue Fork Bistro
- Taco Lane
- Noodle House
- Sunrise Diner
- Metro Transit
- City Cab Co
- Rapid Rail
- Blue Line Scooters
- Northside Power
- Clearwater Utility
- Fiber Net
- Metro Gas
- Maple Court Apartments
- Riverside Lofts
- Oak Street Property
- Starlight Cinema
- Vinyl Vault
- Game Den
- Riverside Theater
- Greenleaf Pharmacy
- Summit Dental
- Wellness Clinic
- Clear Vision Optics
- Paper Trail Supply
- Desk Depot
- Print Hub
- Cable Depot

The vendor is already one of these names, possibly with wrong case, leading/trailing spaces, repeated spaces, tabs, or ONE adjacent-letter swap. Compare the letters of the vendor to the names and choose the name that differs only in those ways. Output the exact spelling from the list.

Rules:
- Ignore the category column completely. It is not evidence for the vendor.
- Never substitute a different vendor, even one in the same category.
  - "Metro Gas" must NOT become "Clearwater Utility".
  - "City Cab Co" must NOT become "Metro Transit".
  - "Wellness Clinic" must NOT become "Clear Vision Optics".
  - "Paper Trail Supply" must NOT become "Desk Depot".
  - "Fiber Net" must NOT become "Clearwater Utility".
- Two names share a word; compare the whole string ("Riverside Lofts" vs "Riverside Theater").
- If the vendor already matches exactly, keep it unchanged.

Return only id and vendor for every row, in the same order, as a JSON array. Every value a string. No commentary.
