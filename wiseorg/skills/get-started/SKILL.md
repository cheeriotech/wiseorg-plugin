---
name: get-started
description: "Introduce WiseOrg and show what it can answer. Use when someone has just connected WiseOrg, asks what WiseOrg can do, or asks how to use it."
---

# Get started with WiseOrg

WiseOrg is the person's company brain: their workspace's customer accounts, meetings, emails, documents, tickets and tasks, plus Wise, an agent that researches across them. Everything is read as the signed-in person, so they see only what they can already see in WiseOrg.

## Steps

1. Check the connection with one small read: call `list_meetings` with `limit` 3, or `find_accounts` with `limit` 3.
   - If the call fails with a sign-in error, tell them to reconnect WiseOrg, and stop.
   - If it returns nothing, say the workspace may not have connected any sources yet, and point them to Settings → Connections in WiseOrg.
2. In two or three sentences, say what is there: for example, how many accounts and how recent the latest meeting is. Use only what the tools returned.
3. Offer three things to try, matched to what you found:
   - "Which accounts renew in the next 60 days, and which look at risk?" (renewal-pipeline)
   - "Prep me for my next call with <account>." (meeting-prep)
   - "What happened with <account> since <date>?" (customer-catch-up)
   - "Ask Wise <a question that needs research across sources>." (deep-research)

## Rules

- Never invent accounts, numbers or meetings. If a tool returns nothing, say so.
- Nothing can be sent or changed from here. Any change Wise proposes waits for the person's approval inside WiseOrg.
