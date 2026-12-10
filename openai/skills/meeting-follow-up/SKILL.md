---
name: meeting-follow-up
description: "Turn a WiseOrg meeting into a follow-up: decisions, action items with owners and due dates, and a draft recap message for the person to send. Use after a call, or when asked for a meeting recap, notes, action items or a follow-up email."
---

# Meeting follow-up

## Steps

1. Find the meeting: `list_meetings` with a name, account or attendee in `search` if they gave one, otherwise the most recent. If more than one could be meant, list the top three (title and date) and ask. Stop until they answer.
2. Call `get_meeting` with its `file`. Use the notes and, if needed, the transcript.
3. Pull out:
   - **Decisions:** what was agreed.
   - **Action items:** each with an owner and a due date, only where the meeting says so. Otherwise write "owner not stated" or "no date given".
   - **Open questions:** anything left unresolved.
4. Draft a short recap message in the person's voice: a thank-you line, the decisions, the action items, and the next step. Keep it under 150 words.
5. Show the draft and tell them to send it themselves from their email or chat app.

## Rules

- Never add commitments, owners or dates the meeting doesn't contain.
- Don't send anything. Nothing can be sent from WiseOrg's connector; the draft is for the person to review and send.
- If the meeting has no notes or transcript (`hasTranscript` false and empty notes), say so and stop.
