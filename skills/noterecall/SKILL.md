---
name: noterecall
description: Save, search, read and edit the user's personal notes in NoteRecall. Use when the user asks to note, jot down, remember or record something (记一下、记下来、帮我记), asks what they wrote or decided before (我之前记过、上周记了什么), or wants to read or change a saved note. Do not use it for answering questions that need no notes.
---

# NoteRecall

NoteRecall keeps the user's own notes on their computer. Use the tools of the `noterecall` MCP server.

## Saving a note

When the user asks you to note something, call `note_add` with the text **in the user's own words**. Do not
summarise, translate or tidy it: the note is their memory and is stored verbatim.

The answer says the note went to the **inbox** and gives a filing suggestion (type, places, tags). Tell the user
it is in the inbox and what was suggested. The user confirms the filing in the NoteRecall app; never say a note
has been filed.

## Finding and reading notes

- `note_search` finds the notes that are relevant to a question or topic, best matches first, and returns the
  matching passage of each. Pass the user's question as `query`, in their language. It understands time words
  (yesterday, last week, 上个月, 11月) and then looks only at notes saved in that period.
- `note_list` lists notes, newest first. `view` is `all` (default), `inbox` (not filed yet) or `today` (today's
  plans). `query` keeps only notes that contain a piece of text.
- `note_get` returns one note in full, by the id that `note_list` or `note_add` gave.

## Answering from the user's notes

Call `note_search` first. Then answer **only from the passages it returned**:

- Quote the passage a statement rests on, word for word, and name the note (its title or id) and the date it
  was saved.
- If no passage covers the question, say that no note was found. Do not fill the gap from general knowledge,
  and do not guess what the user might have meant to write.
- Use `note_get` when you need the whole note around a passage.

## Editing a note

Call `note_update` only when the user asks to change a note. Pass the complete new text. The filing does not change.

## When the notes folder is read-only

Some hosts run tools in a sandbox where the user's notes folder cannot be written. `note_add` then says the note
is **parked in a temporary folder** and moves into NoteRecall the next time the app is opened. Pass that on to
the user in plain words. In such a sandbox `note_search` and `note_list` only see notes saved from the sandbox,
not the user's notebook; when a search finds nothing there, say that you could not look in their notebook from
here rather than that they never wrote it down.

## When a tool refuses

If a tool says the free trial has ended, give the user the address from its answer: that page is where they
sign in or buy. Reading notes still works after the trial.
