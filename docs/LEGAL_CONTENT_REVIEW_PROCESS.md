# WomenScope — Legal Content Review & QA Process

## 1. Content Verification Cycle
Review all legal, helpline, and translation content **quarterly** (and immediately after any enacted amendment or government notification):

| Area | Source to Verify | Owner | Last Verified |
| --- | --- | --- | --- |
| Constitution of India | https://legislative.gov.in/constitution-of-india/ | Legal Reviewer | Dec 2026 |
| PWDVA, 2005 | https://www.indiacode.nic.in/handle/123456789/2021 | Legal Reviewer | Dec 2026 |
| POSH Act, 2013 | https://www.indiacode.nic.in/handle/123456789/2104 | Legal Reviewer | Dec 2026 |
| BNS, 2023 (criminal) | https://www.indiacode.nic.in/handle/123456789/20062 | Legal Reviewer | Dec 2026 |
| BNSS, 2023 (procedure) | https://www.indiacode.nic.in/handle/123456789/20099 | Legal Reviewer | Dec 2026 |
| Helplines (`112`, `181`, `1930`, `1098`, `15100`) | https://wcd.nic.in/ & https://nalsa.gov.in/ | Content Ops | Dec 2026 |
| English ↔ Tamil Legal Terms | Native legal translator review | Localization Lead | Dec 2026 |

## 2. Translation Quality Rules
- Legal terms must be reviewed by a qualified bilingual reviewer before release.
- Never ship unverified machine translations for legal rights, sections, or helplines.
- Keep meaning identical across English and Tamil (`AppStrings`, category titles, disclaimers).

## 3. Release Testing Checklist
Before each Android release, run:
```bash
flutter analyze
flutter test
flutter build apk --release --dart-define=ENV=prod
```
Verify manually on physical/emulated Android devices (compact phone, tablet, landscape, dark mode, 1.3x font scale, TalkBack):
- Splash → Onboarding → Language switch (EN/TA) → Login / Guest Mode
- All 5 bottom-nav / rail tabs preserve state and back navigation returns to Home
- Search filters (`All`, `Rights`, `Laws`, `Articles`, `Scenarios`), suggestions, and recent searches
- Learning Centre progress tracking, resume button, and quiz scoring/review
- Bookmarks persist offline across app restarts and clear cleanly via **Manage / Delete My Data**
- Emergency & Legal Resources display verified numbers, HTTPS links, and disclaimers
