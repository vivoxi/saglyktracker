# Saglykly ädim — All-in-one Health Companion
## Project plan v2
### *(working/internal name: Saglyk tracker; consumer-facing name: **Saglykly ädim** — "Healthy step")*

**One-line:** An ad-supported, offline-first **all-in-one health companion in Turkmen and Russian** for Turkmenistan — steps, water, intermittent fasting, weight, calories, and blood pressure/sugar in one app — where the moat is the language and the local food, not the feature list, and the only thing ever paid is convenience (automatic cloud backup), never anything health-critical.

**Framing:** This is the deliberate opposite of [*Saglyk depderi*](saglyk-depderi-plan.md). That app's bet is *small, sharp, honest* — focus as the weapon. This app's bet is **breadth as the weapon, with localization as the only moat that breadth can't buy.** The global health-tracker market is enormous, mature, and uniformly *not Turkmen*: MyFitnessPal, Lifesum, Yazio, Zero, Samsung Health, Google Fit — all account-walled, English or thin-Russian, and none can count a plate of palaw. Beating any one of them on features is hopeless. Beating all of them *at once, in Turkmen, ad-light, offline, on cheap phones* is a different game with no incumbent in it. The primary goal is still **fame and household penetration**; ads are a modest income stream that the offline architecture lets us keep almost entirely as margin.

**Sibling relationship:** Same brand house as *Saglyk depderi*; the two are not competitors but a focused product and a broad one aimed at different jobs. The notebook is for the diagnosed elder and their caretaker. The tracker is for the **young-to-middle urban self-tracker** who installs apps, shares them, and tells their friends — the demographic that *creates fame*. **Medicine reminders are ceded entirely to the notebook sibling** and are not on this app's roadmap for now; the tracker stays a self-tracking app, not a clinical-reminder app. Where the two might overlap (BP/sugar), the tracker carries the lighter, self-serve version. They share the **Turkmen food database** (built once for the brand house) but use **separate Drift schemas and separate app builds**, and ship and version independently.

---

## The strategic bet (read this before cutting anything)

1. **Localization is the entire moat.** Not features, not design, not AI. A Turkmen/Russian UI plus a Turkmen *food* database is a wall no incumbent will climb for a market this size. Everything else in the app is commodity; protect the two things that aren't.
2. **Offline-first is margin protection.** Revenue is ad-supported plus one small paid convenience tier — but ads are thin in this market, so the app only works financially if marginal cost per user stays near zero. **Offline-first keeps every recurring server cost off the books**, which turns whatever ad revenue exists into margin rather than break-even. All core data is local; the only server cost we ever take on is the *optional, paid* cloud-backup tier, which pays for itself by design.
3. **Almost everything is free; the only paid thing is convenience, never safety.** Every competitor paywalls macros, custom fasting windows, unlimited history, export. Here all of that is free and ad-supported. The single paid tier is **automatic live cloud backup** — and even then, a free one-tap manual export always exists, so no user is ever locked away from their own health history. Nothing health-critical is ever behind the paywall.
4. **Ads must not cost trust.** An ad-funded health app risks spending the exact trust the brand exists to build. The rule: ads live only in low-stakes surfaces (the "today" home, list footers), **never interleaved into data entry, charts, or any health-reading view**, never full-screen interstitials over a logging flow, and **never targeted on health data**. If an ad placement would make the app feel like it's watching the user's health to sell to them, it doesn't ship.
5. **Breadth must ship as a sequence or it ships as nothing.** This is the failure mode that kills everything-apps. The roadmap below is ordered by *ship-speed and download-pull first, content-cost and risk last.*

---

## Audience & competitive position

- **Hero user:** 18–40, urban, owns a mid-range Android or iPhone, follows fitness/diet content, currently uses a foreign app in a language they half-understand and a calorie database that has none of their food. They will download, rate, and *share*.
- **Global incumbents:** crowded and excellent, but uniformly English-first, account-walled, cloud-first, and blind to Turkmen food and household measures. Their architecture (accounts, ads, cloud) is the very thing that prevents them from matching the free+offline+Turkmen combination.
- **Local:** assume none; do the standard 10-minute manual check (IMO channels, local APK stores) before building.
- **The gap:** a credible all-in-one health app a Turkmen speaker can use in their own language, that knows what çörek and dograma are, that costs nothing to use and asks for no account. No one ships it.

---

## The wedge & module sequencing

**Design principle: modules are toggleable per user.** The app opens to a customizable "today" of tiles; the user enables only the modules they want. The 22-year-old runs steps + water + fasting + calories; someone else runs weight + pressure. Same binary, same schema, different faces — and this is what lets one app honestly serve a broad audience without feeling bloated to any one user.

| Stage | Module | Why here | Needs | Rough effort |
|---|---|---|---|---|
| **v1 (launch wedge)** | **Steps + Water + Intermittent fasting + Weight** | Mass-appeal, zero content database, no hard reminder engine. Ships fast, pulls downloads, earns the fame. | Health Connect / HealthKit read; simple timers; one-number logging; charts | Low |
| **v1 (also)** | **Calorie / food counter + Turkmen food database** | The moat — pulled into v1 because the database is **bootstrapped upfront** (320-entry starter built now: `foods_tk_v1.csv`, with confidence + local-verification flags per row), so content no longer gates the launch. Keep the v1 DB scope **bounded** (a few hundred high-frequency entries) so it doesn't re-introduce launch-gating risk. | The Turkmen food DB (starter built; see below) | High |
| **v2 also** | **Automatic live cloud backup (paid tier)** | The one paid convenience. Free manual export already exists; this adds set-and-forget sync. | **Firebase Auth + Cloud Storage**; activation/unlock machinery | Medium |
| **v3** | **BP / blood-sugar tracker** | Deepens the medical side; the "show your doctor" export lives here. | Logging schemas, charts, PDF/image export | Medium |
| **v3.x** | **Polish: macros, custom fasting protocols, themes, reminder sounds, extended export** | The free-features payload — drip them as updates to keep the app in the store's "recently updated" and the user's notifications. | — | Low each |

**On including the food counter in v1:** the calorie counter is the best feature but historically the slowest, because it needs Turkmen food data. That risk is mitigated by **building the starter database upfront** — a bounded ~few-hundred-entry set (320-entry starter already created, each row carrying a confidence + local-verification flag) rather than an open-ended content project. Steps/water/IF/weight remain the zero-content quick wins that can ship even if the food module slips. **Discipline to hold:** cap the v1 food DB at high-frequency entries and accrete the rest post-launch — an unbounded database is the one thing that can still make the launch date recede.

---

## Module specifications

### Steps (v1)
Read the OS-counted step total via **Health Connect (Android) / HealthKit (iOS)**. **Do not build a background step-counting service** — battery-manager warfare, loses to preinstalled apps, and honesty matters: label it "from your phone's counter." A daily tile, a weekly chart, a user-set goal. Nearly free; never the reason to install, always a reason to open.

**Coverage caveat (Health Connect tested after v1):** because device testing of Health Connect on the common local Android set is deferred until after v1, the steps tile must **degrade honestly** — if no step source is present or readable, the tile shows "step counter not available on this phone" rather than a silent zero, and the app stays useful on its other tiles. Treat steps as a bonus tile, not a load-bearing one, until coverage is confirmed.

### Water (v1)
Tap to add a cup/bottle (user-set sizes in household terms). Daily goal, simple ring/tile, gentle optional reminders ("haven't logged water since morning"). Pure local state. The single cheapest mass-appeal feature in the app.

### Intermittent fasting (v1)
Pick a protocol (16:8, 18:6, custom), start/stop the fasting window, a live countdown tile, a history of windows. No food data needed — it's a timer with a good UI. Highly viral in the fitness-content audience, trivially cheap to build well, and — with steps — carries the daily-open retention story now that medicine reminders are out.

### Weight & body (v1)
One number, big keypad, a line chart over time, optional goal as a neutral gray band (user-entered, never pushed — see boundary). Optional waist/body-fat fields hidden by default.

### Calorie / food counter (v1)
Search the Turkmen food database, log a portion in **household measures** (one çemçe, one bölek, one käse — not grams, though grams available for the precise), see calories and macros, a daily total against a user-set goal. This is where localization stops being a translation job and becomes a *data* job — and why it's the moat.

### Automatic cloud backup — paid (v2)
The one paid tier, and a convenience only. Free users keep the one-tap manual export to their own IMO/Files forever; paying users get **set-and-forget automatic cloud backup and cross-device restore**. Built on **Firebase Auth + Cloud Storage** (chosen): no project-pause gotcha, anonymous→linked auth so the account only appears when someone pays, and pay-as-you-go pricing that tracks paying users so the tier funds itself (storage ~$0.026/GB/mo; restore-only egress is rare). Health history is never *locked* behind it — the free manual path always returns the user's full data.

### BP / blood-sugar (v3)
Sys/dia/pulse and glucose (with fasting/after-meal tag, **mmol/L** — confirm locally). Big keypad, line charts, episodes-as-timeline. A clean **"show your doctor" image/PDF export** of the last 30/90 days — the paper-diary clone and a quiet viral vector (it travels to clinics with the app's name on it).

---

## The Turkmen food database (the moat — treat as its own project)

The single largest cost and the only durable competitive advantage. It must be **owned, not licensed**. **A 320-entry starter is already built (`foods_tk_v1.csv` + `FOOD-DB-README.md`)**, each row carrying confidence and local-verification flags — it is now the critical path to a v1 that ships with the moat included. Name an owner and a weekly entry target to grow it; the bounded scope is what keeps it from gating the launch.

- **Scope v1:** a few hundred entries — Turkmen dishes (palaw, dograma, işlekli, manty, çorba, gutap…), staples (çörek, süýt, gatyk, çaý), and the common packaged goods on local shelves. Starter covers the highest-frequency items; the rest accretes post-launch.
- **Unit model:** household measures first (çemçe / käse / bölek / sany), with gram equivalents underneath. Calories + the four macros per portion.
- **Build method:** the starter CSV exists (dish, TK/RU name, household portion, grams, kcal, carbs, protein, fat, source) — accrete into it. Cross-reference published composition tables; **have a local cook or two sanity-check the portion grams and recipe dishes before ship** (the starter values are approximate).
- **Boundary:** the database *informs*, it never *advises*. No "you should eat," no good/bad food coloring. Calorie and macro numbers next to a goal the user set themselves — that's the line.
- **Long-term:** this same database powers a future *Saglyk depderi* food module too; build it once for the brand house.

---

## Engineering

**Reused from the brand house:** Flutter + Drift/SQLite offline architecture; one-tap zipped backup/restore (export to the user's own IMO saved messages, gentle periodic nag); dual-language **TK/RU** field labels and a full localization layer; the activation/unlock pattern (now used for the paid backup tier).

**Cross-platform from day one: Android and iOS simultaneously.** Flutter carries most of this, but the platform health integrations diverge — **Health Connect on Android, HealthKit on iOS** — and store/review, notification, and background-task rules differ. Budget for two platform spikes, not one, and for an Apple developer account and App Store review lead time in the launch schedule.

**Offline-first, no account required to use the app, near-$0 marginal cost.** All core data is local. No login and no cloud for the free experience. The only server-touching feature is the optional paid backup tier, built on **Firebase (Auth + Cloud Storage)** so its cost is covered by its price (pay-as-you-go, scales with paying users only). This is forced by the thin ad economics and is also the privacy story for free.

**Localization is a first-class subsystem, not an afterthought.** Two complete languages (TK/RU) from line one, including number/date formats and the food database's bilingual names. Budget real time for Turkmen UI copy that reads naturally, not machine-translated.

**Ads integration (the trust-sensitive part).** Constrain placement hard per strategic bet #4: ad slots only on the "today" home and list footers, no interstitials over logging flows, no ads on any health-reading or chart view, no targeting on health data, and a single tasteful format. Keep ad code isolated behind one interface so networks can be swapped/added and the paid tier (or a future ad-free option) can switch it off cleanly.

**Ad stack (chosen — AdMob deferred):** **Yango Ads as primary demand + AppLovin MAX as the mediation layer. AdMob is deferred.** Rationale is payout, not just eCPM: the developer is relocating Turkey → Turkmenistan, and Google payments profiles are locked to the payee's tax-residence country (cannot be changed without recreating the account), plus Google's phone/SMS verification breaks on a SIM/country switch — making AdMob the worst network to depend on mid-move. The chosen stack:
- **Yango Ads** — the international, Dubai-based Yango Group brand of the **same Yandex adtech** (same SDK lineage, same 600k+ advertiser / 60+ DSP demand pool; "Yandex Ads" is just the Russia-facing entity of the identical product). Strong CIS + emerging-market demand fits the TK/RU Central Asian audience far better than AdMob's generic fill. **Contract through the Yango (Dubai) entity, not the Yandex one** — same ads, but payout aligns to the developer's UAE entity and avoids the Russian-entity cross-border friction. Integrates direct or via MAX.
- **AppLovin MAX** (`applovin_max` Flutter plugin, iOS+Android) — **backup ad monetization**: a mediation layer providing secondary/fallback fill when Yango doesn't fill, and competing Yango's demand per impression to lift eCPM. Pays via **PayPal** (also ACH/wire), low thresholds (~$20 PayPal, $100 network min), NET-15. Can be added after a Yango-direct launch (true to the "easy first app").
- **AdMob — deferred.** Can be plugged into MAX later *only* via a stable **UAE-anchored payments profile** (the `saglobal.ae` entity, whose country doesn't change when the developer relocates), if the extra global fill is wanted.
- Payout note: this stack routes income through **Yango (Dubai) + PayPal (AppLovin)** with zero Google dependency.

**Data loss (free tier has no cloud by design).** The retention asset *is* the longitudinal history, so losing it is the worst outcome. For free users, mitigate with a genuinely low-friction backup: one-tap export to own IMO, and a *zero-touch* auto-export to local/Files storage on a schedule. The paid tier replaces this with true automatic cloud backup. Be honest in-app that local auto-export is a weaker safety net than cloud backup — a factory reset or uninstall can still take local data with it.

---

## The medical boundary (inherited, absolute)

**Log, track, chart, export. Never interpret.** No "this reading is dangerous," no dose advice, no "is this normal?", no calorie scolding, no allergen identification. The only reference visuals allowed are optional **target ranges the user enters as given by their doctor**, drawn as neutral gray bands — no red zones, no alarm language. A visible "this app does not replace your doctor" line. The boundary tightens, not loosens, as modules are added: the food + symptom modules must never be arranged to imply causation ("ate X → felt Y"). Ads are held to the same line — no health-product targeting, no ad dressed up as a health recommendation.

---

## Money

**Two income streams, both light, fame still first.** The job of this app is **fame, downloads, daily opens, and household penetration** — but unlike v1 of this plan, it now carries modest revenue:

1. **Ads** — non-intrusive, constrained to low-stakes surfaces, never targeted on health data (see strategic bet #4 and Engineering). Stack is **Yango Ads (the Dubai-entity brand of the Yandex adtech — strong CIS/emerging-market demand, payout aligned to the UAE entity) + AppLovin MAX (mediation, PayPal payout); AdMob deferred** to avoid Google's country-locked payout profile during the developer's relocation. Thin per-user revenue in this market, which is exactly why the offline architecture matters: ads are margin, not break-even.
2. **One paid convenience tier — automatic cloud backup (v2).** Set-and-forget cloud backup and cross-device restore, wired through the brand house's activation/unlock machinery. The free manual export always remains, so nothing health-critical is paywalled.

**Held in reserve, not built now:** a future ad-free upgrade (likely bundled with the backup tier), a richer food-database tier, cosmetic themes. The core tracking stays free forever; nothing health-critical is ever paywalled.

---

## Distribution (the fame engine)

1. **Built-in virality** — every shareable artifact carries the app's name: the "show your doctor" export, a fasting-streak card, a weekly-steps card, a weight-progress card. Make sharing one tap; let the watermark travel through IMO and social.
2. **Play Store + App Store, TK/RU listings** — ship on both stores from launch (iOS is built simultaneously), in Turkmen and Russian, targeting in-country users.
3. **Fitness & health content creators** — the hero audience follows them; a Turkmen-language all-in-one tracker is a natural thing for a local fitness page to recommend.

---

## Risks

| Risk | Mitigation |
|---|---|
| **Ships nothing (everything-app trap)** | Hard sequencing: launch the light bundle; never gate the launch on the food database or any single hard module |
| **Ads spend the trust the brand is built on** | Constrained placement (low-stakes surfaces only, no interstitials over logging, no health-data targeting); ad code isolated behind one interface so it can be switched off |
| **Thin ad revenue can't cover any real cost** | Offline-first keeps marginal cost near zero; the only server cost (cloud backup) is paid and self-funding |
| **Paywalling backup reads as paywalling safety** | Free one-tap manual export always exists; only *automatic cloud* backup is paid; never lock a user away from their own history |
| **Health Connect/HealthKit coverage unknown (testing deferred to post-v1)** | Steps tile degrades honestly ("not available on this phone"); treat steps as a bonus tile, not load-bearing, until coverage confirmed |
| **Two platforms double the surface area** | Flutter shared core; budget two platform spikes (Health Connect + HealthKit), Apple account and App Store review lead time |
| **Food database is bottomless / never "done"** | Ship v2 with a few hundred high-frequency entries; accrete in a spreadsheet starting now, with a named owner; "done enough" beats complete |
| **Localization feels machine-translated** | Treat TK copy as a first-class deliverable, human-reviewed |
| **Data loss with no cloud (free tier)** | Low-friction one-tap IMO export + zero-touch local auto-export; honest in-app note that cloud backup (paid) is the stronger safety net |
| **Drifting into medical advice** | The absolute boundary; neutral gray user-entered bands only; disclaimer line; never add "smart" verdicts; no health-targeted ads |
| **Bloat fatigue (app feels like several apps)** | Per-user module toggles; "today" shows only enabled tiles; each persona sees a focused app |

---

## Sequencing

| When | What |
|---|---|
| Now (background) | Starter Turkmen food DB built (`foods_tk_v1.csv`) — assign owner + weekly target to grow it, and get a local cook to verify portions; manual local-competition check; confirm units (mmol/L) and a doctor's paper-diary format; create Apple developer account |
| Week 1 | Drift schema (modules, profiles, logs, food); localization scaffold TK/RU; platform health-read spikes (Health Connect + HealthKit — read path only); ad SDK isolated behind one interface |
| Week 2 | Light bundle: steps, water, intermittent fasting, weight + charts; customizable "today" with module toggles |
| Week 3 | Calorie/food counter UI (household measures) + import starter food DB; food-search and daily-total-vs-goal |
| Week 4 | Free backup/restore + zero-touch local auto-export; ad placement (Yango, constrained surfaces); cross-platform testing (Android + iOS) |
| Week 5 | UX polish; bilingual copy review (incl. food DB); store assets for both Play Store and App Store |
| Week 6 | Soft launch to a pilot group; fix what real users stumble on |
| Week 7 | Public launch: Play Store + App Store, TK/RU, shareable cards live, content-creator outreach |
| v2 | Automatic cloud backup (paid tier); food-DB expansion; post-v1 Health Connect/HealthKit device-coverage testing |
| v3 | BP/sugar + "show your doctor" export |
| v3.x | Macros, custom fasting protocols, themes, sounds, extended export — drip as free updates |

---

## Naming note

Brand house consistent with *Tikinçi depderi* and *Saglyk depderi*. **Consumer-facing name chosen: "Saglykly ädim" ("Healthy step").** It carries a useful double meaning — evokes the v1 steps tile literally, and "a step toward health" as a broad motivational brand — and is cleanly distinguishable from the sibling *Saglyk depderi* ("the health notebook"), with no diary/notebook overlap. "Saglyk tracker" remains the internal/working name only.

Watch-item: "ädim" (step, singular) could read to a literal user as a pedometer-only app; the motivational reading dominates and the customizable "today" screen shows the breadth on open, but gut-check the name with a few native speakers during the Week-4 copy review. The two app names must stay distinguishable at a glance in a list of installed apps.

---

## Open decisions (confirm before Week 1)

- [x] **Launch wedge confirmed:** light bundle (steps/water/IF/weight) **+ calorie/food counter in v1** (starter DB built upfront); no medicine module.
- [x] **App name chosen: "Saglykly ädim" ("Healthy step").** Distinct from *Saglyk depderi*; native-speaker gut-check during Week-4 copy review.
- [x] **Separate Drift schema** from the notebook (shared **food database** only); separate app builds.
- [x] **Ad stack chosen: Yango Ads (primary demand, Dubai entity) + AppLovin MAX (mediation); AdMob deferred behind a UAE-anchored profile.** Still to confirm: (a) Yango Ads payout method/threshold to the UAE entity / Wise / PayPal and whether a maintained Flutter plugin exists; (b) AppLovin PayPal account region accepted. Plus sign-off that no ad placement touches health views.
- [x] **Backend for the paid cloud-backup tier chosen: Firebase Auth + Cloud Storage** (no project-pause, anonymous→linked auth, pay-as-you-go self-funds the tier).
- [ ] Apple developer account + App Store review timeline factored into the launch date.
