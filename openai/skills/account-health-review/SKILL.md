---
name: account-health-review
description: "Review one customer account's health in WiseOrg (ARR, renewal, owner, churn risk, recent activity) and say what needs attention. Use when asked how an account is doing, whether a customer is at risk, or for an account health check."
---

# Account health review

## Steps

1. Find the account: call `find_accounts` with the name or domain in `search`.
   - If several accounts match, list them (name plus one or two fields) and ask which one. Stop until they answer.
   - If none match, say so and ask for another name or domain.
2. Call `get_account` with the account's `id`. Its fields (ARR, plan, renewal date, owner, lifecycle, risk) are the source of truth: use them as they are.
3. Look at recent activity:
   - `list_meetings` with the account name in `search` and `since` set to 90 days ago. Open the newest one or two with `get_meeting`.
   - `search_brain` with the account name plus "issue OR complaint OR escalation OR renewal", `since` 90 days ago.
4. Write the review:
   - **Snapshot:** ARR, plan, renewal date, owner, risk, exactly as `get_account` gave them.
   - **What happened recently:** three to five dated points, each with its source (meeting title or page title).
   - **Watch-outs:** signals of risk you found, each tied to a source. If you found none, say so; don't guess.
   - **Suggested next step:** one or two concrete actions for the owner.
   - The account's WiseOrg link from `get_account`.

## Rules

- Never compute or invent ARR, dates or risk scores. If a field is empty, write "not recorded".
- Keep facts and your judgement apart: label the watch-outs and next step as your suggestions.
- Nothing can be changed from here. If they want to update the account or message the customer, they can do it in WiseOrg, or ask Wise (deep-research), whose proposed changes wait for their approval.
