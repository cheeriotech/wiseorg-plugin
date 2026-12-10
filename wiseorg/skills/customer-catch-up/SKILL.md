---
name: customer-catch-up
description: "Catch up on everything that happened with a customer over a period, as a dated timeline from WiseOrg's meetings, emails, tickets and documents. Use when asked what happened with an account, for a customer history, or to get up to speed after time away."
---

# Customer catch-up

## Steps

1. Settle the account and the period. If no period was given, use the last 30 days and say so.
2. `find_accounts` then `get_account` for the current facts (owner, ARR, renewal, risk), to frame the timeline.
3. Collect events in the period:
   - `list_meetings` with the account in `search` and `since` set to the start of the period.
   - `search_brain` with the account name, `since` and `until` set to the period, `limit` 20. Run a second search with the main contact's name if the first returns little.
4. Build a timeline, oldest first: date, what happened (one line), source.
5. End with a summary of where things stand now: open issues, what changed, and anything that needs the owner's attention, each tied to a timeline entry.

## Rules

- Every timeline entry needs a date and a source from the tools. Leave out anything you can't date.
- If the period has no activity, say so; don't stretch the window without saying.
- Read-only: suggest next steps, but the person acts on them in WiseOrg.
