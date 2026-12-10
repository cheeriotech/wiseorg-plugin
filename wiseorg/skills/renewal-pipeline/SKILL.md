---
name: renewal-pipeline
description: "List customer renewals coming up in a time window from the WiseOrg account book, with ARR, owner and risk, and flag the ones that need attention. Use for renewal forecasts, \"who renews this month/quarter\", or a renewal risk list."
---

# Renewal pipeline

## Steps

1. Settle the window. If they didn't give one, use the next 60 days and say so.
2. Call `find_accounts` with no `search` and `limit` 100. Each account's `fields` holds the account book's columns; find the renewal date column (named like "Renewal date" or "Contract end").
   - If `total` is more than the accounts returned, say the list covers the first 100 accounts only.
   - If no renewal date column exists, say so and stop; don't infer dates from other fields.
3. Keep the accounts whose renewal date falls in the window. Sort them by date.
4. For the accounts marked at risk, or the three largest by ARR, call `get_account` and check recent activity with `search_brain` (account name plus "renewal", `since` 90 days ago).
5. Answer with a table: account, renewal date, ARR, owner, risk, and a one-line note with its source. Then give totals: the number of renewals and the sum of ARR, using only the values shown.

## Rules

- Use the account book's values exactly. Never estimate a missing ARR or date; show "not recorded".
- Say which window and which date column you used.
- This is read-only. To change a renewal date or owner, the person edits the account in WiseOrg.
