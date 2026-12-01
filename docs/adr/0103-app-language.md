# ADR-0103: App language: 14 languages, in Settings and in the options menu
- Status: Accepted (P06h, 2026-11-04; the owner's request)
- Date: 2026-11-04
- Deciders: the owner; implementation
- Related: [ADR-0045](0045-ui-foundation-theme-density-i18n.md) (the l10n infrastructure; U-D11 "English only for now" is amended here), [ADR-0102](0102-documents-grid.md) (the same kind of device setting)
## Context
The app had its strings in an ARB file (English only) and no language choice. The owner wants English, French, German, Chinese, Japanese, Korean, Vietnamese, Thai, Spanish, Portuguese, Norwegian, Swedish, Finnish and Russian, chosen in Settings and quickly from the options button of the app bar.
## Decision
1. **The languages** and their ARB codes: `en`, `fr`, `de`, `zh` (Simplified), `ja`, `ko`, `vi`, `th`, `es`, `pt` (written for Brazil, readable in Portugal), `nb` (Norwegian Bokmål), `sv`, `fi`, `ru`. The picker lists them in the owner's order, each by its own name (Français, 日本語, Norsk bokmål …; a constant list, not ARB text), after "System language".
2. **The choice** is a device setting, `ui.language`: a code, or "system" (the default; a missing or unknown value is system). `SettingsService.appLanguage()` / `setAppLanguage()`. The composition root reads it before the first frame (`initialLanguageProvider`), so the app does not start in the wrong language. The provider keeps a choice made while the first read is still running.
3. **System language** follows the device's list of languages: the first one the app has. Norwegian (`no`, `nn`) shows Bokmål. If none matches, English.
4. **Effect at once.** `MaterialApp.router(locale:)` takes the choice; `Intl.defaultLocale` follows the language shown, so weekday and month names (`schedule_text.dart`) change with it.
5. **Two entries, one dialog.** A "Language" row in Settings (with the name of the current language) and a "Language" entry in every screen's options menu (`options-language`, after Search). Both open `showLanguagePicker`. The dialog says that some parts are not translated yet.
6. **The editor.** `flutter_quill` has its own strings in fewer languages than the app (it has no Norwegian Bokmål). A delegate (`QuillLocalizationsFallback`) gives its English where it has none; without it the app raises an error in that language.
7. **Layout.** The font drop-down in Settings is bounded (160 px); with a long name and the largest text on a narrow phone it took the whole row and failed. Found by the test of long languages.
8. **Translation policy.** A new ARB message needs all 13 translations: a test (`l10n_coverage_test`) checks, for every language, the same keys as `app_en.arb`, the same placeholders (and plural and select forms), no metadata of its own, `LifeFlow`, `[[`, `]]`, `GGUF` kept, and that not more than 35 % of the messages equal the English. `tools/l10n/l10n_tool.dart` (`check-all`, `missing <code>`, `merge`) helps.
## Quality of the translations
Machine translation (13 parallel passes, each checked by the tool), **not read by a native speaker**. The owner can read Vietnamese; the others need a review before they are relied on. Doubtful strings the passes reported:
- `spLook` ("Look"), `eachPeriodCountsThe`, `iTickIt` (fragments of a sentence), the space roles (`spRole`, `spMakeRole`), `aiClassConfidential`, the colour names (`ovColor*`);
- `ttsLanguage` and `ttsNoVoiceFor` (a language name inside a sentence);
- Chinese `calNoEvents` and `calCancelledEvent`; the Thai word for "habit";
- "Space" is rendered in different ways (German keeps "Space", Norwegian "område", Swedish "Utrymme").
## Not in this step (still English)
- Text built in code: the helpers in `habit_text.dart`, `messages.dart` (`describeFailure`), `schedule_text.dart`, strings put together in `task_actions.dart` ("Repeats", "Moved", "Another time"), and the raw `Text('…')` literals counted by FF-ARCH-10 (baseline 44 in 9 files).
- The reminders' notification text (`reminder_service.dart`), the assistant's prompts and answers, and the refusals of commands (they reach the UI as English sentences; a phase 2 moves the helpers and gives refusals stable codes).
- Traditional Chinese, Portuguese of Portugal, and a separate language for the assistant.
- Fonts: Chinese, Japanese, Korean and Thai use the device's fonts (the bundled fonts have Latin, Cyrillic and Vietnamese). To check on the devices.
## Consequences
- The release size grows by the 13 ARB files (about 927 messages each) and the generated code.
- Every new string costs 13 translations; the coverage test makes that visible instead of letting English leak.
- Mixed screens (a translated label beside an English sentence built in code) are expected until phase 2.