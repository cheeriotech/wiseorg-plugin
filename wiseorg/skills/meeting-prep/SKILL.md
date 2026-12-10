---
name: meeting-prep
description: "Prepare a short brief before a meeting with a customer, using WiseOrg's account record, past meetings and emails. Use when asked to prep for a call, brief before a meeting, or \"what should I know before I meet <customer>\"."
---

# Meeting prep

## Steps

1. Work out who the meeting is with: an account name, or a person's name or email. If it isn't clear, ask, and stop until they answer.
2. Account facts: `find_accounts` with the name, then `get_account` with the id. Note ARR, plan, renewal date, owner and risk.
3. Past meetings: `list_meetings` with the account or person in `search` (`limit` 10). Open the latest two or three with `get_meeting` and pull out decisions, open questions and action items, with owners.
4. Everything else: `search_brain` with the account name and "email OR ticket OR issue", `since` 60 days ago. Read a key page in full with `read_page` only when a snippet is not enough.
5. Write a brief that fits on one screen:
   - **Who and what:** the account in two lines (plan, ARR, renewal, owner).
   - **Last time:** what was agreed at the last meeting, with its date.
   - **Open items:** action items still open, with owners, and any unresolved issues or tickets.
   - **Watch-outs:** risks or sensitive topics, each with its source.
   - **Suggested agenda:** three to five points.

## Rules

- Cite each fact's source (meeting title and date, or page title).
- If the person has no past meetings with them, say so plainly instead of filling the gap.
- Only the person's own or attended meetings are visible. If something seems missing, say they may not have access to it.
