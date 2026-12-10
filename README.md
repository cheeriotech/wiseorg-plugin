# WiseOrg plugin

WiseOrg is a company brain: it connects a company's CRM, meetings, email, documents and support tools into one picture of every customer. This plugin brings WiseOrg into Claude (Claude.ai, Claude Desktop, Claude Code) and into ChatGPT and Codex.

## Layout

- `wiseorg/` is the Claude plugin (Claude.ai, Claude Desktop, Claude Code): `.claude-plugin/plugin.json`, `.mcp.json` and `skills/`.
- `openai/` is the ChatGPT and Codex plugin package: `plugin.json`, `mcp.json`, `assets/` and a copy of the same `skills/`. Upload it as a ZIP of that folder's contents.
- `sync-skills.sh` copies `wiseorg/skills` into `openai/skills` after a skill changes.

## What it contains

- **The WiseOrg MCP server**, a remote server at `https://app.wiseorg.ai/mcp`. Signing in uses OAuth with your WiseOrg account; nothing is installed or run locally.
  - Read tools: `search_brain`, `read_page`, `find_accounts`, `get_account`, `list_meetings`, `get_meeting`, `list_tasks`, `read_chat`.
  - `ask_wise` hands a question to Wise, WiseOrg's research agent. Any change Wise proposes waits for your approval inside WiseOrg.
- **Skills** (`skills/`), plain-text instructions that use those tools:

| Skill | What it does |
| --- | --- |
| `get-started` | Checks the connection and shows what you can ask |
| `account-health-review` | One account's ARR, renewal, owner, risk and recent activity, with watch-outs |
| `renewal-pipeline` | Renewals in a time window with ARR, owner and risk |
| `meeting-prep` | A one-screen brief before a customer meeting |
| `meeting-follow-up` | Decisions, action items and a draft recap for you to send |
| `customer-catch-up` | A dated timeline of what happened with a customer |
| `deep-research` | Ask Wise a question that needs research across many sources |

## What it sends where

The plugin runs no code. The skills only tell the assistant which WiseOrg tools to call. Each tool call goes to `app.wiseorg.ai` as the person who signed in, and it sees only what that person can see in WiseOrg. What a tool returns goes to the AI app you use, under that app's terms. A question sent to `ask_wise` is saved as a chat in your WiseOrg. Nothing is sent to customers or changed from the plugin.

## Install

In Claude.ai or Claude Desktop, add WiseOrg from the connector directory. In Claude Code:

```
/plugin install wiseorg --marketplace cheeriotech/wiseorg-plugin
```

In ChatGPT or Codex, add WiseOrg from the plugin directory. For other apps, see https://wiseorg.ai/ai-apps.

## Requirements

A WiseOrg account. Create a workspace at [wiseorg.ai](https://wiseorg.ai).

## Links

- Docs: https://wiseorg.ai/ai-apps
- Privacy: https://wiseorg.ai/privacy
- Terms: https://wiseorg.ai/terms
- Support: support@wiseorg.ai
