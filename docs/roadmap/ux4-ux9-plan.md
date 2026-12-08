# UX4–UX9: richer tasks and events (plan and the owner's decisions)
- Date: 2026-12-05
- Asked by the owner on 2026-12-05. The decisions below are his answers to the feasibility check.
- Each step has its own branch, ADR, tests and checklist rows, and is merged after the owner approves.

## Where things stood
- **Location:** an event's location is plain text. A task has none, and there are no coordinates or map.
- **Links and files:** tasks and events have no web links and no files. Attachments exist only in documents (ADR-0072). They are encrypted, kept on the device and **not synced**.
- **Documents:** they are linked to a task, an event or a goal from the document's page only. A task's page lists them; an event shows none.
- **Notes:** a task's notes are plain text. Checklists exist only in documents.
- **One time only:** a task's occurrence can be skipped or moved. An event's can also take its own title and location. Nothing else can differ per time.
- **Levels:** tasks have four levels (`maxTaskDepth = 4`). Subtasks inherit neither time nor colour, and nothing locks dragging.
- **Timeline and Calendar items:** they show the task's title only, and the complete box always shows.

## The steps and the decisions
| Step | Content | Owner's decisions |
|---|---|---|
| **UX4** (ADR-0115) | The complete box on items can be hidden (then the options menu offers it). Subtasks show the colour of their level-1 task. Items show the parents' titles above the task's. | **Subtasks always take the level-1 task's colour** (Q6). |
| **UX5** | A structured location for tasks and events: a name, coordinates and details ("gate B", "floor 10, room 1016"). Several https links. Choosing a document from the task's and the event's page. | **Coordinates come from a pasted map link or "lat, lng".** A tap opens the device's map app or the browser. No map inside the app for now: no new dependency, no key, nothing sent before a tap (Q1). |
| **UX6** | A checklist on a task, under the notes. For a repeating task, the ticks are per time. | Accepted (Q3). **Also: a checklist from an earlier time can be used again**, for example most of last week's shopping list with a few changes. |
| **UX7** | Files and media (images with thumbnails) on tasks and events, through the attachment store. | **Files stay on the device that added them for now**; other devices show the name and "not on this device" (Q2). Syncing files is a later, larger step. |
| **UX8** | What can differ per time: notes and checklist, location, subtasks. Three layers, each over the one before: (a) the task; (b) each "time": its own rule or each extra time, for all its occurrences; (c) one occurrence. Example: weekly English, Thursday's rule with 4 subtasks and Tuesday's repeating extra time with reading and speaking only. | As proposed (Q4). |
| **UX9** | Time inherited in the task tree. A level-1 task's item carries its subtree, folding, with subtasks removable from that time. A scheduled subtask's item shows "1 / 1.1 / 1.1.2", and its parents see that time with that branch only. No extra items, so nothing overlaps. Ticking a subtask within a repeating time counts for that time. Also a "lock subtasks" switch: its subtasks cannot be dragged in the Overview, and their move entries are hidden. | As proposed (Q5, Q7). How dragging changes a task's level, the owner will study later. |

The order UX4 → UX9 was accepted (Q8).
