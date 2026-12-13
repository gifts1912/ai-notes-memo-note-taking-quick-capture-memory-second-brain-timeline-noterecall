# Changelog

## 0.2.2

- Redesigned pages: app views, dialogs, timeline and both the light and dark themes.
- Counts which features are used (add, file, search, ask, polish, export) as anonymous numbers: no note text, questions or file names are sent. `DO_NOT_TRACK=1` turns it off.

## 0.2.1

- DeepSeek Harness plugin: the agent saves and recalls notes through a bundled skill, the NoteRecall page opens in the right sidebar, and `/noterecall` saves, searches or lists the inbox.
- Command line: `search` finds notes without asking the model, `get` prints one note in full. Saving, asking and searching stop when the free trial has ended; listing, reading and exporting keep working.
- In a narrow window the navigation folds into a compact row, so the input box stays on the first screen.

## 0.2.0

- Ask your notes: answers use only what you wrote, each sentence cites the note and the date it was saved, and it says so when nothing is found.
- Timeline browsing with month labels, a year view and quick jump; long days fold.
- Search by Chinese, English, pinyin and initials; questions about a kind of note or a period find the right notes.
- Per-type fields for reading notes and lab notes, a done state for plans, optional automatic filing, and tag clean-up.
- Agents get `note_search`; the command line gets `ask`.
- 7-day free trial, then a monthly membership (¥4.9 a month in mainland China, $2.9 elsewhere), cancellable from the account panel.

## 0.1.0

- First public release: quick capture for ideas, reading notes, lab notes and daily plans in one box; AI suggests a type, where to file and tags, and you confirm. Notes stay on your computer, the model is your own, and everything exports to Markdown. Agents save notes through `note_add`.
