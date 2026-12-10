---
name: deep-research
description: "Hand a question that needs judgement across many sources to Wise, WiseOrg's research agent, and bring back its answer with sources. Use for \"why\" questions, comparisons across many accounts, or anything the direct lookups can't settle, or when the person says \"ask Wise\"."
---

# Deep research with Ask Wise

## When to use it

- Use `ask_wise` for questions that need research and judgement across many sources: "why did expansion stall at our top accounts this quarter?", "which customers raised the same complaint?".
- For a single fact, a single account or a single meeting, use the direct tools instead (`find_accounts`, `get_account`, `get_meeting`, `search_brain`). They are faster and don't use the workspace's AI allowance.

## Steps

1. Write one clear, complete question. Include the accounts, people, time period and what a good answer looks like. If the request is too vague to research, ask one clarifying question first.
2. Call `ask_wise` with `question`. It can take 20 seconds to 2 minutes.
3. If the result says the answer is still being written, wait briefly and call `read_chat` with the `chat_id` it returned. Repeat a few times at most, then give the person the chat link instead.
4. Present Wise's answer faithfully, with its sources and the link to the chat in WiseOrg. Add your own synthesis only if it is clearly labelled as yours.
5. For a follow-up in the same thread, call `ask_wise` again with the same `chat_id`.

## Rules

- Don't change Wise's facts or figures. If they look wrong or conflict with `get_account`, point that out and say `get_account` is the source of truth for account fields.
- Wise sends and changes nothing from here. If it proposes an action, tell the person it waits for their approval in WiseOrg (the chat link opens it).
