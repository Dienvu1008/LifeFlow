# UX device check: the improvements after P06

The owner's check, on Windows and Android, of the improvements made after P06 (one step or a few per change). The agent first runs what a headless suite can and marks it in the Result column (`auto`, `auto + anh`), as in [p06-device-check.md](p06-device-check.md); the owner checks the rest.

| # | Where | Step | Expected | Result |
|---|---|---|---|---|
| | | **UX1: app bars, the date first (ADR-0108)** | | |
| 1 | Both | Calendar, Day view on today | The bar starts with the date, for example "Fri 04 Dec" (no year); then, as room allows, Go to today, Previous and Next, the Timeline, the assistant, the night hours and the zoom buttons | **auto (appbar_flow_test: the order and the titles) + anh: how it looks** |
| 2 | Both | Go to a day of next year (or last year) | The year shows too: "Sun 03 Jan 2027" | **auto (appbar_flow_test: another year) + anh** |
| 3 | Both | Week, Month and Year views | "30 Nov – 06 Dec"; "December"; "2026"; across the new year a week names both years | **auto (calendar_layout_test, appbar_flow_test) + anh** |
| 4 | Android | The phone, Day view, then the biggest text size | The date is never cut; Previous and Next are both on the bar or both in the options menu; whatever is not on the bar is in the menu and works from there | **auto (appbar_flow_test: 11 widths and large text) + anh: on the phone** |
| 5 | Windows | Make the window narrower step by step | The buttons leave the bar from the least important (zoom, night, assistant, Timeline, then the pair, then Today) and appear in the menu; the date stays whole | **auto (appbar_flow_test) + anh: the feel while resizing** |
| 6 | Both | Timeline: open and close the month calendar several times; turn its page; go back to today | The month name does not move; Previous and Next come after Go to today (when Today shows), not on both sides of the month | **auto (appbar_flow_test: positions) + anh** |
| 7 | Android | Timeline on the phone with the calendar open | The month name first; the arrows as a pair on the bar or in the menu | **auto + anh** |
| | | **UX2: focus statistics, the focus page centred (ADR-0109)** | | |
| 8 | Both | Start a focus session (from a task, and one without a task) and open the focus page | The task name, the time and the buttons are in the middle of the screen, across and down; on a wide window it is not stretched | **auto (focus_stats_flow_test: the middle) + anh: how it looks** |
| 9 | Both | Open the drawer | "Focus" is there, after Goals; it opens the statistics | **auto (focus_stats_flow_test, shell_test)** |
| 10 | Both | Before any saved session | The screen says nothing is counted yet and offers to start a session | **auto** |
| 11 | Both | Save two or three sessions (one without a task), then look at Focus | Today, Last 7 days, All time with their times and sessions; the 14 bars, today the strong one; the tasks by time, with "Focus without a task"; a session ended with "Don't save" does not count | **auto (focus_stats_flow_test, focus_stats_store_test) + anh: real sessions** |
| 12 | Both | Tap a task in the list | Its page opens; under the plan, "Focus": the time in all and the sessions; tap it for the recent sessions with their times | **auto + anh** |
| 13 | Both | A task with no focus | Its page says no focus has been counted yet | **auto** |
| 14 | Both | Sync, then look on the other device | The same statistics (the records sync) | **anh** |
| 15 | Android | The phone with the biggest text size | The three totals one under the other; nothing cut off | **auto (focus_stats_flow_test: 360 px, text 1.6) + anh** |
| | | **UX3: the app icon (ADR-0110)** | | |
| 16 | Android | Install the APK built this year, look at the launcher and the app drawer | The person pointing at the clock, hands at 10:10, "2026" below the clock; with any icon shape (circle, squircle, square) nothing is cut | **auto (app_icon_test: the year sets and the safe circle; aapt2: the adaptive layers in the APK) + anh: on the phone** |
| 17 | Android | Android 13+: turn on themed icons (Wallpaper & style) | The icon takes the theme colour, same shape, year readable | **anh** |
| 18 | Android | Read the year on the launcher icon at the normal icon size | The four digits read clearly | **anh** |
| 19 | Android | Long-press the home screen > Widgets > LifeFlow, add the clock | A white card with the person and the clock; the hands show the phone's time and move each minute; the year below the clock; a tap opens LifeFlow | **auto (app_icon_test: the widget geometry; the APK holds the widget and its receiver) + anh: on the phone** |
| 20 | Android | Leave the widget for an hour; change the phone's time zone | The hands keep the time and follow the new zone; no battery warning for LifeFlow | **anh** |
| 21 | Windows | Start the app; look at the title bar, the taskbar and Alt+Tab | The icon shows the current time (hour and minute hands) and the year; it changes at each minute | **auto (WM_GETICON on the running exe: its own icon, at the current time) + anh** |
| 22 | Windows | Pin LifeFlow to the taskbar, close and start it from the pin | The exe, the shortcut and the Start menu show the static icon (10:10, no year); the running window shows the live icon (Windows 11 may keep the pinned icon on the taskbar button: note what you see) | **anh** |
| 23 | Both | Build with `-Plifeflow.iconYear=2031` (Android), or simply next year | The icon shows that year; after 2050 it stays 2050 | **auto (printIconYear: 2025 → 2026, 2031 → 2031, 2051 → 2050)** |
| | | **AUTH1: sign in with Google, Microsoft, Discord, Facebook (ADR-0111)** | | |
| 24 | Both | Profiles > Sign in | Five buttons, in this order: Continue with Google, Microsoft, GitHub, Discord, Facebook; email and password below | **auto (account_flow_test) + anh** |
| 25 | Both | After setting up Google ([setup](../security/sign-in-providers-setup.md)): Continue with Google, choose a Gmail account | The browser opens Google, then returns to LifeFlow; "Signed in with Google."; the drawer says the same | **auto (account_flow_test, account_service_test: the flow with a fake provider) + anh: the real Google** |
| 26 | Both | The same with Microsoft (a personal account such as Outlook/Hotmail) | "Signed in with Microsoft." | **anh** |
| 27 | Both | The same with Discord | "Signed in with Discord." | **anh** |
| 28 | Both | The same with Facebook (the Meta app in Live mode) | "Signed in with Facebook." | **anh** |
| 29 | Both | Sign out, then sign in again with the same provider; then with another provider that uses the same email | The same profile opens again, with its data (one account per email) | **auto (account_service_test: the same account returns to its profile) + anh** |
| | | **AUTH2: create an email account, forgot password (ADR-0112)** | | |
| 30 | Both | After the email setup ([setup](../security/sign-in-providers-setup.md), custom SMTP): Sign in > Create an account; a name, an email outside the team, a password twice | "Enter the code" names the email; an email arrives with a 6-digit code (English and Vietnamese, no link) | **auto (email_account_flow_test; auth_email_code_e2e_test: the template carries the code) + anh: the real email** |
| 31 | Both | Type a wrong code, then the right one | The wrong one: "The code is wrong or has expired"; the dialog stays. The right one: "Account created. You are signed in."; the card says email | **auto + anh** |
| 32 | Both | Create an account again, with an email that already has one | The same "Enter the code" (accounts stay private); no code arrives | **auto (e2e: the same answer) + anh** |
| 33 | Both | Sign out; Sign in > type the email > Forgot password? | The email is already filled in; Send code; a reset email with a code | **auto (email_account_flow_test, e2e) + anh** |
| 34 | Both | Type the code and a new password twice | "Password changed. You are signed in."; the same profile and data; the old password no longer works | **auto (e2e: old refused, new accepted) + anh** |
| 35 | Both | Send a new code twice in a row; a 7-character password; two different passwords | "A new code is on its way" (or "Too many attempts" if Supabase limits it); the password rules show under the fields; nothing is sent | **auto + anh** |
| 36 | Android | Paste the code from the email app (or the keyboard's suggestion) | The 6 digits fill the field; spaces are dropped | **anh** |
| | | **AUTH3: the account's name, email and picture (ADR-0113)** | | |
| 37 | Android | Sign in with Google; open the drawer | Your Google picture in the circle; your Google name; your Gmail address under it; "Signed in with Google" | **auto (account_identity_test, account_service_test) + anh: the real picture** |
| 38 | Both | The same with GitHub, Discord and Facebook | Each account's own picture, name and email | **auto + anh** |
| 39 | Both | Sign in with Microsoft, and with an email account made in the app | The initials (no picture); the name (for email: the one typed at sign-up) and the email | **auto (fallback to initials) + anh** |
| 40 | Windows | A wide window (the rail) | The picture in the rail's circle; hover: the name and the email | **auto + anh** |
| 41 | Both | Turn off the network, sign out and sign in again with the same account (offline sign-in fails; then back online) | The picture from before stays when it cannot be fetched; no wait or error when opening the drawer offline | **auto (offline keeps the picture; no fetch on read) + anh** |
| | | **AUTH4: paintings of Ninh Bình behind the header (ADR-0114)** | | |
| 42 | Android | Open the drawer | A painting behind the header (Tràng An, Tam Cốc, Bái Đính or Hoa Lư); the picture, name, email and provider read clearly in white at the bottom | **auto (paintings_test: the painting, the scrim, white text) + anh: how it looks** |
| 43 | Both | Close the app completely and open it again, a few times | The painting changes from start to start (sometimes the same one: it is random) | **auto (all four can be chosen) + anh** |
| 44 | Windows | A wide window (the rail with labels) | The painted header at the top of the rail, rounded; a click opens Profiles. Make the window narrower until the labels go: the round button, no painting | **auto (paintings_test: wide, narrow) + anh** |
| 45 | Both | Dark theme | The painting is a little darker; the text still reads | **auto (dimmed) + anh** |
| 46 | Both | Settings > Open-source licenses > "Ninh Bình paintings" | The four photos with their authors, licences and links, and the note that they were turned into paintings | **auto (paintings_test: on the licenses page)** |
| | | **UX4: parents' titles, the level-1 colour, the complete box (ADR-0115)** | | |
| 47 | Both | Make "Học machine learning" with a colour, a subtask "Gradient Descent", and under it "GD cho hàm nhiều biến"; schedule the last one; open the Timeline | Its item shows "Học machine learning / Gradient Descent" above its title, and the colour of "Học machine learning" | **auto (ux4_items_test) + anh** |
| 48 | Both | The same item in the Calendar: day view, week view; open its sheet | The block shows the path above the title when it is tall enough; the sheet shows the path | **auto + anh: how it looks** |
| 49 | Both | Change the colour of "Học machine learning"; open a subtask's page and its menu in the Overview | Every subtask takes the new colour; the subtask's page says "Same as Học machine learning" (a tap opens it); its menu has no Colour entry | **auto + anh** |
| 50 | Both | Settings > Appearance > turn off "Complete box on items" | Timeline and Calendar items have no box; their menu starts with "Mark as completed" (or "Mark as not completed"), which works like the box; the Overview keeps its boxes | **auto + anh** |
| | | **UX5: a place with a map point, web links, documents on the page (ADR-0116)** | | |
| 51 | Both | Open a task > Location > Add: name "Tòa D", details "phòng 505"; paste a Google Maps link copied from the browser (or type "21.0285, 105.8542") > Save | "On the map at …" appears while typing; the task page shows "Tòa D" and "phòng 505" with the coordinates | **auto (place_links_flow_test) + anh** |
| 52 | Windows | Tap the map button on the task's Location | The browser opens Google Maps at that point | **auto (the address) + anh** |
| 53 | Android | The same on the phone | The Maps app (or the browser) opens at that point | **anh** |
| 54 | Android | In Google Maps, Share a place > Copy link (maps.app.goo.gl/…); paste it as the map point; tap "Read this short link" | Nothing is read before the tap; then "On the map at …"; Save keeps the point. Offline: the message to open it in the browser and copy the full address | **auto (place_links_flow_test, short_link_test) + anh** |
| 55 | Both | Type "near the lake" as the map point | "No map point in this text…"; Save stays off until the text is cleared or fixed. A name alone (no point) opens a map search for the name | **auto** |
| 56 | Both | Task page > Links > Add: "lms.example.edu/course/42", title "Course"; open it; change it; remove it. Try "javascript:alert(1)" | The link is saved as https://…, opens in the browser, changes and goes; the javascript one is refused | **auto + anh: opens** |
| 57 | Both | Task page > Documents > Link a document; pick one; remove the link. The same on a saved event | The document shows under the item and on the document's page; removing takes it off both | **auto (task) + anh (event)** |
| 58 | Both | New event: title, location "Tòa E", details "phòng 404", map point; "Open in map"; add a link; Save; open it again | All fields are back; the map opens at the point | **auto + anh** |
| 59 | Both | Timeline and Calendar (day sheet) items of that task and event | "Tòa E · phòng 404" under the title; the menu has "Open in map" | **auto + anh: how it looks** |
| 60 | Both | Sync to the other device with this build; then to one still on the older build | The place and links arrive; the older build asks to be updated | **anh** |
| | | **UX6: a checklist on a task, ticked for each time (ADR-0117)** | | |
| 61 | Both | Open a one-off task "Đi chợ"; under the notes, type "Sữa" + Enter, "Bánh mì" + Enter | Both lines appear, the field keeps the focus for the next line; tick "Sữa": "1 of 2"; tap a line to change it, × removes it | **auto (checklist_flow_test) + anh** |
| 62 | Both | Make "Đi chợ" repeat every Tuesday; open it from the Overview | The list shows without boxes and says it is ticked for each time; lines added here are for every time | **auto + anh** |
| 63 | Both | Timeline: open this Tuesday's "Đi chợ"; tick "Sữa"; open next Tuesday's | "Checklist for …" with this time's ticks; next Tuesday's is not ticked; the task's list in the Overview is not ticked | **auto + anh** |
| 64 | Both | This Tuesday: remove "Bánh mì", add "Cà phê" | Only this time changes ("This time has a list of its own"); next Tuesday still has the task's list. Menu > "Use the task's list again" brings it back, "Sữa" still ticked | **auto + anh** |
| 65 | Both | Next Tuesday: menu > "Copy the list of an earlier time…"; pick this Tuesday; change one line | The list of this Tuesday arrives unticked and can be changed for next Tuesday | **auto + anh** |
| 66 | Both | From a time: menu > "Change the list for every time"; add "Trứng"; "Back to this time's list" | Every time that follows the task's list shows "Trứng" | **auto + anh** |
| 67 | Both | An extra time of the task (one-time and repeating): open it from the Timeline and tick | Its own ticks, separate from the task's times | **auto + anh** |
| 68 | Both | Two devices: add a different line on each while offline, then sync | Both lines are on both devices; ticks of one time stay with that time; an older build asks to be updated | **auto (merge) + anh** |
| | | **UX7: files and pictures on tasks and events (ADR-0118)** | | |
| 69 | Both | Task page > Files > "Add a file or picture": pick a photo, then a PDF, then a .docx | The photo shows as a small square; the PDF and the .docx as rows with their size; the note says files stay on this device | **auto (item_files_flow_test) + anh** |
| 70 | Both | Tap the photo; zoom; "Save a copy" | The whole picture opens and zooms; the copy is saved where chosen | **auto + anh** |
| 71 | Both | Tap the PDF row; open the .docx's menu | The PDF opens in the app; the .docx offers "Save a copy" and "Remove the file" | **auto + anh** |
| 72 | Both | Add the same photo again; pick a file over 25 MB | "… is already here."; "This file is larger than 25.0 MB."; nothing added | **auto** |
| 73 | Both | New event in the Calendar: add a file, save; open it again | The file is there | **auto + anh** |
| 74 | Both | Sync to the other device | The files' names show with "On another device"; no save or open there; removing one there removes it here after sync | **auto (merge) + anh** |
| 75 | Both | Settings > Export (with files on this device) | A .zip; restored on a clean install, the task's and the event's files open | **auto (export_archive_test) + anh** |
| | | **UX8: what differs per time, in three layers (ADR-0119)** | | |
| 76 | Both | "English" every Thursday 9–11 (rule) and every Tuesday (a repeating extra time), with notes, room D-505 and four subtasks. Timeline: open this Thursday | The bar "Changes apply to: Every time / This repeat / Only …", the last one chosen; each section says where its value comes from | **auto (time_variations_flow_test) + anh** |
| 77 | Both | Only this Thursday: change the room to E-404 | That item on the Timeline shows E-404; next Thursday and the Tuesdays keep D-505; the task's page from the Overview keeps D-505 | **auto + anh** |
| 78 | Both | A Tuesday: "This repeat" > Choose the subtasks: Reading and Speaking | Every Tuesday's page lists those two ("2 of 4 subtasks"); the Thursdays list all four | **auto + anh** |
| 79 | Both | A Thursday: "This repeat" > notes "Test on Thursdays"; then only this Thursday notes "Quiz" | Next Thursday: "Test on Thursdays" (as every time of this repeat); this one: "Quiz"; "Remove this change" brings back the one before | **auto + anh** |
| 80 | Both | Shopping every Tuesday: "This repeat" > a list; then one Tuesday ticks it; another time its own list | The repeat's list is what each Tuesday ticks; one Tuesday's own list is over it | **auto + anh** |
| 81 | Both | Two devices change the notes of the same Thursday while offline, then sync | One stays, the other is in "Changes to review"; an older build asks to be updated | **auto (merge) + anh** |
| | | **UX9: a time carries its subtree; subtasks ticked per time; the subtask lock (ADR-0120)** | | |
| 82 | Both | "Học machine learning" every Thursday, with "Gradient Descent" > "GD cho hàm nhiều biến", and "Backprop"; Timeline: this Thursday | The item says "0 of 3 subtasks"; a tap unfolds them, indented by level | **auto (tree_times_flow_test) + anh** |
| 83 | Both | Tick "GD cho hàm nhiều biến" on this Thursday's item | Ticked for this Thursday only; next Thursday is not; the subtask is still open in the Overview | **auto + anh** |
| 84 | Both | Give "Backprop" a time of its own | It is its own item with "Học machine learning / …" above its title, and no longer under the parent's item | **auto + anh** |
| 85 | Both | On this Thursday's item, take "Backprop" off this time (−) | It goes from this Thursday only | **auto + anh** |
| 86 | Both | Overview: menu of "Học machine learning" > "Lock the subtasks" (or the switch on its page) | Its subtasks have no handle, a long press does not drag them, their menus have no move entries, nothing can be dropped among them; the task itself still moves | **auto + anh** |
| 87 | Both | Sync with a device on the previous build; edit the task there | The lock, the place, links and files stay (the older build does not clear them); it asks to be updated | **auto (merge) + anh** |
| | | **UX10: a time's sheet and a time's page (ADR-0121)** | | |
| 88 | Both | Timeline: tap an item of a repeating task | A sheet from below: the item (box and menu), this time's notes and checklist progress, "Details of this time" and "See the whole task"; a swipe down goes back to the Timeline | **auto (time_pages_flow_test) + anh** |
| 89 | Both | In the sheet: "Details of this time" (or tap the row) | The page "This time": when, the box of this time, "Changes apply to: This repeat / Only …", notes, checklist, place, subtasks of this time; the task's links, files, documents to open; "See the whole task" | **auto + anh** |
| 90 | Both | On that page change the notes; then open "See the whole task" | The task's own notes are unchanged; the task's page has no "Changes apply to" bar | **auto + anh** |
| 91 | Both | A task that happens once: open its time; change its notes and place; tick a line | No bar; the notes and place are of that time only; the tick is the task's | **auto + anh** |
| 92 | Both | An event (repeating, then one that happens once): its sheet > "Details of this time" > Rename this time, Change the place of this time, Undo | Only that time changes; "For this time only; the event is called …"; the Calendar shows the new title on that day only | **auto + anh** |
| 93 | Both | Calendar: tap a block or chip | The same sheet, with the same ways on | **auto + anh** |
| | | **UX11: notes on events (ADR-0122)** | | |
| 94 | Both | Edit an event: write notes; save; open it again | The notes are there for every time | **auto (event_notes_flow_test) + anh** |
| 95 | Both | Timeline: tap the event; the sheet; "Details of this time"; change the notes; save | The sheet showed the event's notes; this time now says "Changed here"; other times keep the event's notes; the map point of the place stays | **auto + anh** |
| 96 | Both | On that page: "Remove this change" under the notes | The event's notes come back for this time | **auto + anh** |
| 97 | Both | Two devices change the event's notes while offline, then sync | One stays, the other is in "Changes to review"; an older build asks to be updated | **auto (merge) + anh** |
| | | **WS1: the workspace of a wide window: sidebar and tabs (ADR-0123)** | | |
| 98 | Windows | A window wider than 840 | A bar of tabs over the content; the Overview is the first tab; the sidebar on the left | **auto (workspace_test) + anh** |
| 99 | Windows | Choose Timeline, then Calendar in the sidebar; click the tabs; close one (cross, or middle click) | Each screen is a tab, as it was left; closing shows the tab on its left; the last screen cannot be closed | **auto + anh** |
| 100 | Windows | Open a task from the Overview, a time from the Timeline's sheet ("Details of this time"), a document, an event | Each opens as a tab beside the others, not over everything; opened twice it is the same tab; the tab's title follows a rename | **auto + anh** |
| 101 | Windows | In a task's tab: trash it (or archive it); in an event's tab: save | Its tab closes | **auto + anh** |
| 102 | Windows | Drag the sidebar's edge; double click it; the first button of the tab bar | The sidebar is wider or narrower (200–400), back to its width, folded to icons and back | **auto + anh** |
| 103 | Both | Make the window narrower than 840 (or an Android tablet in portrait); Settings > Appearance > "Workspace on wide windows" off | One screen at a time as before; pages over everything | **auto + anh** |
| 104 | Android | A tablet in landscape | The sidebar and tabs; tabs are easy to tap | **anh** |
| | | **WS2: panes side by side (ADR-0124)** | | |
| 105 | Windows | A window wider than 1100: Ctrl+click a task on the Overview | The task opens in a pane on the right; the Overview stays on the left | **auto (workspace_split_test) + anh** |
| 106 | Windows | The split button at the end of the tab bar; then right-click a tab: "Open to the side", "Move to the pane on the right/left", "Close the other tabs" | The shown tab opens beside it (a screen as a second view); the tab moves; the others close | **auto + anh** |
| 107 | Windows | Drag the border between two panes; double-click it | The widths change (never under a fifth); double-click makes them even | **auto + anh** |
| 108 | Windows | Drag a tab onto the other pane's tabs, then onto the right edge of the window | It moves there; on the right edge a new pane (3 at most); a pane left empty goes | **auto + anh** |
| 109 | Windows | With two panes, make the window narrower than 1100 (but wider than 840), then wide again | Only the focused pane shows; choosing a screen in the sidebar shows the first pane; wide again, both side by side as they were | **auto + anh** |
| 110 | Android | A tablet in landscape: open to the side twice | Two panes at most; the border is easy to drag with a finger | **auto + anh** |
| | | **WS3: the layout kept, and keys (ADR-0125)** | | |
| 111 | Windows | Open a task, a document and a time as tabs; open one to the side; drag the border; fold the sidebar; close the app and open it again | The same tabs in the same panes, the same tab shown in each, the same widths, the sidebar folded | **auto (workspace_memory_test, app_integration_test) + anh** |
| 112 | Windows | Trash a task whose tab is open in the other pane, then start the app again | Its tab says the task no longer exists; the other tabs are as they were | **auto + anh** |
| 113 | Both | Switch to another profile and back | Each profile has its own tabs; the other profile's pages are not shown | **auto + anh** |
| 114 | Windows | Ctrl+Tab, Ctrl+Shift+Tab, Ctrl+W, Ctrl+\ (with the cursor in a text field too) | The next or previous tab; the shown tab closes; it opens to the side. Typing in a field is not disturbed | **auto + anh** |
| 115 | Windows | Ctrl+P; type a word without its Vietnamese marks; arrows; Enter; Ctrl+P again and Escape | The open tabs and screens, then the tasks, events, documents and goals that match; Enter opens the chosen one; Escape closes the box | **auto + anh** |
| 116 | Android | A tablet with a keyboard: the same keys | The same as on Windows | **anh** |
| | | **WS4a: readable widths, panes that measure themselves, room for fingers (ADR-0126)** | | |
| 117 | Windows | A wide window: the Overview, the Timeline, Settings, a task's tab; scroll with the mouse over the empty sides | The content is in the middle, no wider than about 840; the wheel over the sides scrolls it | **auto (wide_layout_test) + anh** |
| 118 | Windows | Documents as a list, then as a grid; open a document | The list in the middle; the grid across the pane; the document's text in the middle and its toolbar whole | **auto + anh** |
| 119 | Windows | The Calendar alone in a wide window, then beside another pane | A month alone; a week when its pane is narrow | **auto + anh** |
| 120 | Windows | Hover the cross of a tab and the split button | "Close (Ctrl+W)" and "Open to the side (Ctrl+\)" | **auto + anh** |
| 121 | Android | A tablet in landscape: swipe the tabs; long press a tab and drag it to the right edge; long press another and let go | The tabs scroll; the tab moves to a new pane; the menu shows | **auto + anh** |
| 122 | Android | Drag the border between panes and the sidebar's edge with a finger; close a tab with its cross | Each is easy to catch; nothing is hit by mistake | **anh** |
| | | **WS4b: two columns in wide panes (ADR-0127)** | | |
| 123 | Windows | A wide window, one pane: open a task; type in its notes; make the window narrower, then wide again | Notes, checklist and subtasks on the left; plan, place, links, files and documents on the right; one list when narrow; what was typed stays | **auto (two_columns_test) + anh** |
| 124 | Windows | Timeline: a time's sheet, "Details of this time"; also an event's time | This time, its notes and checklist on the left; its place, links, files and documents on the right | **auto + anh** |
| 125 | Windows | Settings in a wide window; choose each part on the left; change a setting | The chosen part alone on the right; the setting is kept. Narrow: one long list as before | **auto + anh** |
| 126 | Windows | Goals in a wide window with several goals; open one | Cards side by side with their progress; a card opens its goal. The trash is a list | **auto + anh** |
| 127 | Android | A tablet in landscape: the same four | The same, easy to read; two panes side by side show one column each | **anh** |
| | | **UX12: the device's clock, rows that fit, open sheets (ADR-0128)** | | |
| 128 | Both | A narrow window (or a phone): the Timeline with a repeating task that has subtasks, and a subtask with its own time | Each row is as tall as what it shows; nothing runs over the next day's header | **auto (timeline_rows_test) + anh** |
| 129 | Both | Items made in Asia/Ho_Chi_Minh, on Windows and on the phone: the Timeline, the Overview, the Calendar | Only the hour ("09:00"), no zone | **auto + anh** |
| 130 | Both | A task at 09:00 in Europe/Berlin: its row, its sheet, its time's page | The row: the device's hour; the sheet and the page: "15:00 (09:00 Europe/Berlin)" | **auto + anh** |
| 131 | Both | Tap a time with a checklist and subtasks; tick an item in the sheet | Every item and subtask shows at once; the tick is kept for that time | **auto + anh** |
| 132 | Both | Open a task's page and a time's page of a task with subtasks | The subtasks are right under the name | **auto + anh** |
| 133 | Android | Open the drawer | "Space: …" with its button; the spaces are closed until opened | **auto + anh** |
| | | **UX13: items in cards (ADR-0129)** | | |
| 134 | Both | The Overview with a list holding a task with subtasks and an event, and items in no list | The list is a large card; inside it the task and its subtasks share one card, the event has its own; items in no list are cards of their own | **auto (cards_test) + anh** |
| 135 | Both | Drag a task into another list, and a subtask under another task | The cards follow: the task in the other list's card, the subtask in its new task's card | **anh** |
| 136 | Both | Settings > Appearance > Cards: Filled; look at the Overview and the Timeline in light and dark | Each card in a tone of its colour, its text easy to read; items without a colour neutral | **auto + anh** |
| 137 | Both | Cards: Side bar (the default) | Plain cards with a bar of the colour at their side | **auto + anh** |
| 138 | Both | Turn "Complete box on items" off; open a task's menu in the Overview | No box in the Overview, the Timeline or the Calendar; the menu has "Mark as completed" | **auto + anh** |
| | | **UX14: colours for Saturday, Sunday and the day headers (ADR-0130)** | | |
| 139 | Both | Settings > Calendar > Colours: Saturday red; Sunday: the first ready colour (Saturday's) | Both red; the Calendar's month, week, day and year views and the Timeline's month calendar show Saturday and Sunday in red | **auto (day_colours_test) + anh** |
| 140 | Both | Sunday another colour (drag in the square and the hue bar, or type a hex code) | Sunday in its own colour; the sample in the picker showed it before | **auto + anh** |
| 141 | Both | Day headers on the Timeline: a colour | The Timeline's day headers in it; Saturday and Sunday in theirs; today as the theme's | **auto + anh** |
| 142 | Both | Each colour back to "No colour"; light and dark themes | The calendars as before | **auto + anh** |
| | | **UX15: the Calendar's dots in their items' colours (ADR-0131)** | | |
| 143 | Android | The Calendar's month on the phone: a day with a red task, its subtask and a blue event | Three dots: red, red, blue; four or more items: three dots and a + | **auto (calendar_dots_test) + anh** |
| 144 | Both | The Calendar's year view on the same day | A red and a blue dot (each colour once) | **auto + anh** |
| | | **UX16: quieter Timeline items, its calendar in a card, the Documents' speed dial (ADR-0132)** | | |
| 145 | Both | The Timeline with a repeating task, a moved time and an extra time; tap one | No "Repeats", "Moved" or "Another time" on the rows; the sheet says them | **auto (ux16_test) + anh** |
| 146 | Both | Open the Timeline's month calendar | It is a rounded card under the bar | **auto + anh** |
| 147 | Both | Documents: tap +; tap New mind map; tap + and the X | Buttons above the + (New document nearest it); a message that the mind map comes later; the X closes them | **auto + anh** |
| | | **UX17: choosing a span of time on the Calendar's grid (ADR-0133)** | | |
| 148 | Both | Calendar, day or week view: tap an empty slot at 14:30 | A frame 14:30–15:30 with two dots; the + open with New event, New task, Schedule a task here, Schedule an event here (no all-day event) | **auto (time_selection_test) + anh** |
| 149 | Both | Drag the bottom dot down an hour, then the top dot up half an hour | The frame and its times follow in 15-minute steps; it never gets shorter than 15 minutes | **auto + anh** |
| 150 | Both | With a span chosen, tap New task (or New event) and save | The item has the span's start and end; the frame and the + go | **auto + anh** |
| 151 | Both | Tap the X of the +; then choose a span and page to the next day | The frame goes each time | **auto + anh** |
| 152 | Both | Tap an event on the grid; drag its bottom dot; tap an empty slot | Its sheet shows and the grid still answers; the event ends later and keeps its place and notes; the sheet goes and a new frame shows | **auto + anh** |
| 153 | Both | Tap one time of a repeating task, drag its bottom dot | Only that time is longer; the other times keep the series' length | **auto + anh** |
| 154 | Both | Long-press an item and drag it to another hour | It moves as before | **anh** |
| | | **UX18: the Timeline as a time grid (ADR-0134)** | | |
| 155 | Android | Timeline: tap the grid button in the app bar; close and reopen the app | The time grid: three days from today, 00:00–23:00 filling the height; it opens as a grid again; the button is on the bar (not only in the menu) | **auto (timeline_grid_test) + anh** |
| 156 | Both | Swipe the days to the left past the end of the month | The corner's "Nov 2026" is pushed out by "Dec 2026"; the app bar says December; Today appears and brings today back | **auto + anh** |
| 157 | Both | Swipe far back and far ahead | Days keep coming, with their items, without jumps | **auto + anh** |
| 158 | Android | Pinch up and down on the hour bar; pinch sideways in the days | The hours get taller (then scroll) and never shorter than the screen; the days get wider or narrower, the first day stays | **auto + anh** |
| 159 | Both | A day with an all-day item | Its item is in the row under the dates and scrolls with them | **auto + anh** |
| 160 | Both | Tap an empty slot, then New task; tap an event and drag its bottom dot; long-press an event and drag it to the next day | As on the Calendar's week (UX17); the Calendar shows no frame from it | **auto + anh** |
| 161 | Both | Menu: Skip days without items; then Show every day | Only days with items, today and the first day; then every day again; the choice is kept | **auto + anh** |
| 162 | Windows | Ctrl+wheel over the hours, then over the days | The hours zoom; the number of days changes | **auto + anh** |
| | | **UX19: a PDF as a document of its own (ADR-0135)** | | |
| 163 | Both | Documents: + → Add a PDF, choose a PDF | It opens on its pages at once (no text page first); its title is the file's name; the tree shows it with a PDF icon | **auto (pdf_document_test, pdf_integration_test) + anh** |
| 164 | Both | On its page: menu → Rename; also find, zoom, read aloud | The new title shows; the viewer's buttons work as before | **auto + anh** |
| 165 | Both | In the tree: its menu → New subdocument | The subdocument is under it; the PDF keeps its fold and a PDF mark | **auto + anh** |
| 166 | Both | Open a document that already held a PDF (made before this version) | Unchanged: its text, and the file in it | **auto + anh** |
| 167 | Both | Sync to the other device (with this version), open the PDF there | "On another device" (files stay on the device that added them), its menu there | **anh** |
| 168 | Both | Move it to the trash, open it from the trash, Restore | A banner with Restore over its pages; back in the tree | **auto + anh** |
| | | **UX20: a linked document's preview as a sheet or a popup (ADR-0136)** | | |
| 169 | Both | Settings → Documents → A linked document: In a popup; then in a document tap a [[link]] | A popup in the middle with the linked document's title and start; Keep reading closes it; Open opens the document | **auto (link_preview_test) + anh** |
| 170 | Both | Close and reopen the app; tap a link at once | Still a popup (the choice is kept on this device); the other device keeps its own | **auto + anh** |
| 171 | Both | Settings → Documents: At the bottom; tap a link | The sheet from the bottom, as before | **auto + anh** |
| | | **UX21: toggles: collapsing part of a document (ADR-0137)** | | |
| 172 | Both | In a document, choose three lines and tap the toggle button (the circled arrow) | The first line gets an arrow; the other two move in under its text | **auto (toggle_flow_test) + anh** |
| 173 | Both | Tap the arrow; then the "2 more lines" bar | The two lines hide behind the bar; they come back | **auto + anh** |
| 174 | Both | Close a toggle, Ctrl+Z (Windows) | The lines come back | **auto + anh** |
| 175 | Both | Close a toggle, leave the document and open it again; then open it on the other device | Closed again here; open on the other device (the state is this device's) | **auto + anh** |
| 176 | Both | Close a toggle, search for a word inside it | The document is found (the text is all there) | **anh** |
| 177 | Both | Open the document in an older build (before UX21), if one is at hand | All lines shown, open; nothing lost | **anh** |
| | | **UX22: New task on the +, a tap on a link, the picker as a sheet, day and week fitting the height (ADR-0138)** | | |
| 178 | Both | Overview: tap + | "New task" beside "New list" and "New event" | **auto (ux22_test) + anh** |
| 179 | Both | In a document, tap a [[link]] once (Windows: a plain click; Android: a tap) | The preview (sheet or popup); no caret, no keyboard, also after closing it | **auto (link_preview_test) + anh** |
| 180 | Both | Calendar or Time grid: tap a slot, then Schedule a task here | A sheet from the bottom with a long list; no keyboard; the search button beside the title opens the search | **auto + anh** |
| 181 | Both | Calendar: Month, then Week (and Day) | The hours reach the bottom of the screen; zoom in to scroll; zoom out stops there; back to Month and Week fits again | **auto + anh** |
| | | **UX23: one sheet to add a task or an event (ADR-0139)** | | |
| 182 | Both | Overview: + then New task; also a list's Add task, a task's Add subtask, the Calendar's and the Time grid's slot then New task | The same sheet from the bottom: title (keyboard up), start, end, due, repeat, place, notes; a subtask has no Task/Event switch | **auto (add_sheet_test) + anh** |
| 183 | Both | In the sheet type a title and notes, then tap Event | Same title and notes; a start at 09:00 today (or the slot's); no due date | **auto + anh** |
| 184 | Both | Fill it in, tap Add | Added; the sheet goes; it shows where it belongs (its list, its time) | **auto + anh** |
| 185 | Both | Type a title, tap Open the full page | It is added, and its own page opens for the rest (files, checklist, reminders, calendar) | **auto + anh** |
| 186 | Android | On the phone, the sheet with the keyboard up | Nothing cut off; the fields scroll above the keyboard; Add reachable | **auto + anh** |
| | | **UX24: times on the time grid, and an item's times on its page (ADR-0140)** | | |
| 187 | Both | A task's Schedule… (or an event's editor): the button on the right of When | The time grid instead of Start and End; other planned items faded; the deadline still a field | **auto (schedule_on_grid_test) + anh** |
| 188 | Both | On the grid tap a free time, then another; drag the dots of one | Chips 1. and 2. above; the first is its own time, the second an extra time; Save keeps both | **auto + anh** |
| 189 | Both | Remove a chip with its x; tap the button again | The span goes; back on the fields Start and End are the first span | **auto + anh** |
| 190 | Both | A repeating task on the grid: drag one of its times | Only that time moves; the others stay | **auto + anh** |
| 191 | Both | Set the editor's time zone to another one | The grid button is off; its tooltip says to set this device's zone first | **auto + anh** |
| 192 | Both | A task's page (and an event's editor), at the end: Its times | A grid of its times first; List shows them from today; a tap opens that time | **auto + anh** |
| | | **UX25: documents pinned to a time (ADR-0141)** | | |
| 193 | Both | Calendar Day or Week (or the Time grid): tap a free time, then + and Pin a document here | A sheet with every document (its parents under its title); the one tapped shows as a block with a pin in that span | **auto (document_pins_flow_test) + anh** |
| 194 | Both | Tap the pinned block | Its sheet: To read, its time; Open the document opens it; Remove the pin takes it away | **auto + anh** |
| 195 | Both | Drag the pinned block, or tap it and drag its bottom dot | It moves (or ends later); the same on another device after a sync | **auto + anh** |
| 196 | Both | Pin the same document at another time | Two blocks; nothing repeats | **auto + anh** |
| 197 | Both | Timeline list on that day | A row with a pin: To read, its time; a tap opens the document; its X removes the pin | **auto + anh** |
| 198 | Both | Put the document in the trash, then restore it | Its pins go with it and come back | **auto + anh** |
| | | **UX26: arranging the navigation (ADR-0142)** | | |
| 199 | Android | Open the drawer, tap Arrange the menu at the end | A list of every destination with a handle and a tick; Settings cannot be unticked | **auto (nav_arrange_test) + anh** |
| 200 | Both | Drag Calendar to the top by its handle; untick Habits; Done | The drawer (and on Windows the rail) shows Calendar first and no Habits | **auto + anh** |
| 201 | Both | Restart the app | The same order and the same hidden ones on this device; another device keeps its own | **auto + anh** |
| 202 | Windows | Settings → Appearance → Arrange the menu → As at first | The app's own order again, everything shown | **auto + anh** |
| | | **UX27: the add sheet above the keyboard (ADR-0143)** | | |
| 203 | Android | Overview: + then New task (and New event; and a slot's New task on the Calendar) | The keyboard comes up; the title field shows above "Open the full page" and "Add"; typing goes into the title | **auto (add_sheet_keyboard_test) + anh** |
| 204 | Android | Calendar slot → Schedule a task here → the search button, type | The search field and the list stay above the keyboard | **anh** |
| | | **UX28: folders of documents (ADR-0144)** | | |
| 205 | Both | Documents: + then New folder; give it a name | It shows first, above "Not in a folder" and the documents in none | **auto (document_folders_test) + anh** |
| 206 | Both | Drag a document onto a folder's row (long press on the phone, the handle on Windows) | It goes first in that folder, one step in; the folder opens | **auto + anh** |
| 207 | Both | Drag a document just below another, then move the finger right (or left) | Right: it goes under that document; left: out to its parent's level | **auto + anh** |
| 208 | Both | Drag a folder above another; fold it; restart the app | The new order; still folded | **auto + anh** |
| 209 | Both | A folder's menu: Rename, Colour, To the trash, then Undo | Renamed and coloured; gone with its documents, then back with them | **auto + anh** |
| 210 | Both | Grid view | Folders as cards first; a tap opens one; + New document goes in it; Back leaves it | **auto + anh** |
| 211 | Both | The other device after a sync | The same folders, with the same documents in them | **anh** |
| | | **UX29: mind maps in Documents (ADR-0145)** | | |
| 212 | Both | Documents: + then New mind map; give it a title | The mind map editor opens with its root; its words in the app's language | **auto (mind_map_documents_test) + anh** |
| 213 | Both | Add children and siblings, drag nodes, undo and redo; the toolbar on the phone and on Windows | Works by touch, mouse and keyboard; nothing cut off on the phone | **anh** |
| 214 | Both | Wait 10 s, or go back; open it again | Everything is there; History has the saves | **auto + anh** |
| 215 | Both | The menu: Export as an image, PDF, SVG, OPML, Markdown | A save dialog for each; the files open elsewhere | **auto (OPML, SVG) + anh** |
| 216 | Both | Search for a word in a node; the other device after a sync | The mind map is found; the other device shows the same map | **anh** |
| | | **UX30: flowcharts in Documents (ADR-0146)** | | |
| 217 | Both | Documents: + then New flowchart; give it a title | The flowchart editor opens with Start joined to End; its words in the app's language | **auto (flowchart_documents_test) + anh** |
| 218 | Both | Add steps from Shapes (a sheet on the phone, beside on Windows), connect them by dragging from a port, edit text by double tap, undo and redo | Works by touch, mouse and keyboard; nothing cut off on the phone | **anh** |
| 219 | Both | Properties: change a step's type and colour, a connector's label; Auto layout; Check | The changes show; the layout preview applies; the check lists the problems | **anh** |
| 220 | Both | Wait 10 s, or go back; open it again; History → an earlier save → Restore | Everything is there; the restored flowchart shows in the editor | **auto + anh** |
| 221 | Both | The menu: Export as an image (PNG), as a flowchart file (JSON) | A save dialog for each; the image opens elsewhere; the JSON opens in the Flowchart demo | **auto (JSON) + anh** |
| 222 | Both | Search (the editor's and Documents' search) for a step's text; the other device after a sync | Found in both; the other device shows the same flowchart | **anh** |
| | | **UX31: mind maps and flowcharts drawn on their grid cards (ADR-0147)** | | |
| 223 | Both | Documents → Grid, with a mind map and a flowchart | Each card shows its map drawn small (whole, centred), not text; light and dark theme | **auto (data_card_thumbnails_test) + anh** |
| 224 | Both | Edit the map, go back to the grid; a large map (100+ nodes) | The card shows the change; scrolling the grid stays smooth | **auto + anh** |
| | | **UX32: subprocesses of a flowchart (ADR-0148)** | | |
| 225 | Both | A flowchart: add a Subprocess step, type its name, select it, Properties → Create subprocess | A flowchart opens, titled as the step, under the first in the Documents tree; Back returns to the first | **auto (flowchart_documents_test) + anh** |
| 226 | Both | Open subprocess again; long press the step (context menu); put the subprocess in the trash and try again | It opens the same one, none made again; with it in the trash a message says it is not here | **auto + anh** |
| | | **S5-1: the Sketch packages (ADR-0149); nothing else changes for the user** | | |
| 227 | Both | Settings → About → Open-source licenses | The list has "Noto Sans (font, bundled by sketch_flutter)" besides the three LifeFlow fonts; the app looks and works as before | **auto (sketch_integration_test) + anh** |
| | | **S5-2: sketches in Documents (ADR-0150)** | | |
| 228 | Both | Documents: + then New sketch; give it a title | The sketch editor opens: a toolbar, a white canvas; with sync off, "This device only" above (S5-4d: not with sync on); its words in the app's language | **auto (sketch_documents_test) + anh** |
| 229 | Android | Draw with the finger and, if there is one, the S Pen; use undo and redo; pinch to zoom; two fingers to move | It draws smoothly; the pen draws and the finger pans in Sketch mode (touch interacts in Whiteboard mode); nothing is cut off | **anh** |
| 230 | Android | Add a text and a sticky note: the Samsung keyboard comes up; type with accents (Vietnamese) | The text is where it was put; the keyboard does not cover it; the accents are right | **anh** |
| 231 | Both | Draw, wait 2 s, leave the page, come back; then draw and switch to another app and back | The drawing is there each time (the saves are in History, row 236) | **auto + anh** |
| 232 | Both | Documents: Grid; put the sketch in a folder, in the trash, back; rename it; delete it for good | The card shows the pen icon (and "This device only" with sync off); a sketch in the trash is shown and cannot be changed; deleted for good it is gone | **auto + anh** |
| 233 | Both | With sync on and a second device: sync | **Superseded by S5-4 (rows 256, 260): the sketch now syncs.** Text documents sync as before | **auto (sync_review_test) + anh** |
| | | **S5-3a: a restore keeps the files first (ADR-0151)** | | |
| 234 | Both | Export with the files (.zip); on a clean install (or after deleting a photo's file) restore it | The documents, photos and sketches are all there and open; nothing says "on another device" | **auto (export_archive_test) + anh** |
| 235 | Android | Fill the storage nearly full, then restore a large .zip | A message says the files could not be kept and nothing was changed; the data is as it was | **anh** |
| | | **S5-3b: the history of a sketch (ADR-0152)** | | |
| 236 | Both | A sketch: draw, wait, draw more; menu, History | Versions newest first, each saying why (saved, saved automatically) and when; a tap shows that drawing | **auto (sketch_documents_test) + anh** |
| 237 | Both | In History: open an older version, Restore this version | The sketch is that drawing again, as a new version at the top; nothing was lost | **auto + anh** |
| 238 | Both | Draw for a long while (more than 20 pauses) | History does not grow without end: the latest 20 autosaves stay, the saves you made stay | **auto + anh** |
| 239 | Both | Restore a .zip of several hundred MB | It restores, or says it is too large (over 1 GB); on the phone, watch that the app does not close | **anh** |
| 240 | Both | Documents as a grid with a sketch (a drawing, an empty one) | The sketch card shows its drawing, fitted and centred ("This device only" under it with sync off); an empty sketch shows the pencil icon; scrolling a grid of many sketches stays smooth | **auto + anh** |
| 241 | Both | Open a sketch, draw, go back to the grid (and restore an older version from History) | The card shows the drawing again, up to date, without leaving the grid or reopening the app | **auto (sketch_thumbnail_test) + anh** |
| 242 | Both | In a sketch: the toolbar's image button, choose a photo | The photo appears in the middle, can be moved and resized; after a pause it is saved; leave and reopen: the photo is still there | **auto (sketch_images_test) + anh** |
| 243 | Both | Insert a photo over 25 MB, and one over 8,192 px a side; and a file that is not an image | Each is refused with a message in your language; the drawing is unchanged | **auto + anh** |
| 244 | Both | In History, open a version that has a photo; Restore this version | The version shows its photo; restored, the sketch has the photo again as a new version | **auto + anh** |
| 245 | Both | Export everything to a .zip and restore it on a clean install | The sketch comes back with its photos | **auto (export_archive_test) + anh** |
| 246 | Android | Insert a photo from the gallery and one just taken with the camera; a sketch with several 12 MP photos | The picker returns them; the sketch opens and saves without the app closing or becoming slow (memory is not measured) | **anh** |
| 247 | Both | A sketch with a few strokes: menu, Export as PNG, choose 2× | The file is saved where you choose; it opens as a white page with the drawing, at the size listed | **auto (sketch_export_test) + anh** |
| 248 | Both | A very large sketch (strokes spread far apart): Export as PNG | Sizes that are too large are listed as such and cannot be chosen; the others work; the app does not close | **auto + anh** |
| 249 | Android | The largest PNG the list allows, on the phone | It is made, or the app is left open and says it could not; note the size at which the phone fails (the limits are not measured) | **anh** |
| 250 | Both | A sketch with photos: Export as Sketch file; open the file in the Sketch app or import it | The photos are in the file; with a photo missing, the question comes first | **auto + anh** |
| 251 | Android | Export a profile with files: Save in Downloads (and in Google Drive) | The system's "save as" opens; the .zip is saved there, whole (it opens as a zip); Cancel saves nothing | **anh** |
| 252 | Android | Restore the .zip just saved (on the phone, and on a clean install) | Everything comes back; the app does not close; afterwards the app's cache does not keep a copy (Settings, App info, Storage) | **anh** |
| 253 | Both | Export a profile of more than 100 MB (photos, sketches) | The size is said first; Export goes on, Cancel writes nothing; a note shows while it works | **auto (data_flow_test) + anh** |
| 254 | Both | Restore a .zip of 1 to 2 GB | It is restored, or says why; the app stays open; note how long it takes and whether the phone slows down | **anh** |
| 255 | Windows | Export, then look in the app's data folder (exports) | The .zip is not left there after it is saved (or cancelled) | **auto (export_archive_test) + anh** |
| 256 | Both | With sync on, make a sketch on one device; sync both | The other device lists it with its title and opens it with its drawing (since S5-4b the files sync; row 260 has the photo) | **auto (sketch_sync_test) + anh** |
| 257 | Both | Restore the same backup on two devices, change one sketch on each, sync both | Sync: Changes to review names the sketch; its History shows a "Conflict" version; Take the other shows that drawing | **auto + anh** |
| 258 | Both | Try to move a sketch into a shared space; ask the assistant about a sketch's title | The move is refused; the assistant does not see the sketch | **auto + anh** |
| 259 | Both | Delete a document (and a sketch) for good from the Trash; export the profile; restore the file on another device or a clean install | It restores; the deleted items do not come back | **auto (purged_export_test) + anh** |
| 260 | Both | After the migration is applied: make a sketch with a photo on Windows; sync both | On the phone the sketch opens with its drawing and photo (no "not on this device") | **auto (sync_supabase_e2e_test) + anh** |
| 261 | Both | On the phone, open History and an older version of that sketch | It opens (taken from the server when opened) | **auto + anh** |
| 262 | Both | Before the migration is applied (or with no connection to Storage): make a task and a sketch; sync | The task reaches the other device; the sketch waits; Sync says it could not finish | **auto (sketch_sync_test) + anh** |
| 263 | Both | Sync settings: Delete my data from the server | Done; the Storage bucket in the dashboard has no folder of that workspace left | **auto (remote_contract_test) + anh** |
| 264 | Both | With sync on, open Documents (grid) and a sketch | Neither the card nor the sketch page says "This device only"; with sync off, both say it again | **auto (sketch_documents_test) + anh** |
| 265 | Both | After a sync with nothing left to send, open Settings → Sync | "Drawings on the server: …" with about the size the dashboard's sync-files bucket shows for this workspace, and "A free plan holds 1 GB of files in all" | **auto (sketch_sync_test, sync_flow_test) + anh** |
| 266 | Both | Before the migration is applied: make a sketch; sync; open Settings → Sync | A notice says the server did not take drawings; sketches stay on this device; a task made at the same time reaches the other device | **auto (sketch_sync_test, sync_flow_test) + anh** |
| 267 | Both | With no connection to Storage only (or turn off the network during a sync with a large sketch) | The notice says the drawings wait to be sent; it goes away after a sync that sends them | **auto + anh** |
| 268 | Both | Delete a sketch for good from the Trash; sync on both devices; check the bucket now, and again more than 30 days later | Its files are still there at first; after 30 days (at the first sync of a day) they are gone, and the room shown is smaller | **auto (sketch_sync_test) + anh (optional, needs a month)** |
| 269 | Both | In a sketch's menu: Link to a task or goal…, pick a task; open the task | The task lists the sketch; tapping it opens the sketch | **auto (sketch_documents_test) + anh** |
| 270 | Both | Calendar: pin a sketch to a time; tap the pin; sync the other device | The pin opens the sketch; the other device shows the pin and opens the same drawing | **auto (sketch_sync_test) + anh** |
| 271 | Both | In a text document type [[ and part of a sketch's title; pick it; open the link; then the sketch's Backlinks and linked items | The sketch is offered and opens; its backlinks list the text document | **auto (sketch_documents_test) + anh** |
| 272 | Both | Search for a sketch's title | The sketch is found and opens | **auto (sketch_documents_test) + anh** |
| 273 | Both | With a shared space: open a sketch's menu in the list and on its page; then move a folder that holds a sketch to the space | No "Move to a space…" for the sketch; the folder's move is refused and says a sketch stays personal | **auto (sketch_documents_test) + anh** |
| 274 | Android | After the release build was installed over the old app (19 Dec): open LifeFlow | Every task, event, document and sketch is still there; Sync works; nothing asks to be set up again | **anh** **OK, anh, 2026-12-29**: the data is all there, Sync works, nothing asked for setup |
| 275 | Windows | Open the release build (build\windows\x64\runner\Release\lifeflow_app.exe); use it a little; close it | Your data is there; it closes without an error (the data before was backed up, ADR-0163) | **auto (launch and close) + anh** **OK, anh, 2026-12-29**: used a little, closed without an error |
| 276 | Android | Draw a sketch with many strokes (a few pages of notes); pan and zoom; keep drawing for a minute | Panning stays smooth; note whether the page pauses when it saves (after a pause in drawing) | **auto (run_sketch_perf.ps1) + anh** |
| 277 | Android | Export a large sketch as PNG at 2x | It is saved, or says why; the app does not close | **auto (run_sketch_perf.ps1) + anh** |
| 278 | Android | In a sketch of a few thousand strokes: draw, stop for 2 seconds (it saves), and pan right away; leave the page and come back | The page never freezes while it saves; what you drew is there | **auto (run_sketch_perf.ps1, save_pause) + anh** |
