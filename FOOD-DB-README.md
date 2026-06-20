# Saglykly ädim — Turkmen food database (v1 starter)

`foods_tk_v1.csv` — the seed dataset for the calorie/food counter. This is the **moat**: a Turkmen food database no incumbent has. Built once for the brand house (also powers a future *Saglyk depderi* food module).

## Status
- **320 entries** covering high-frequency Turkmen dishes, soups, breads/pastries, dairy, eggs, beverages, fruit, nuts/seeds, vegetables, grains/legumes, meat/offal/cured meat, salads, fast food, sweets, condiments, and common packaged items.
- This is a **bounded v1 set**, not the finished database. Keep accreting (regional variants, more packaged shelf goods), but hold scope so it never gates the launch.
- ⚠️ **Nutrition values are approximate** — compiled from standard food-composition tables and typical recipes. Each row now carries a **`confidence`** rating and a **`needs_local_verification`** flag; **84 recipe-dependent dishes are flagged for local verification**. A local cook/nutritionist should sanity-check the flagged portion grams and recipe-based dishes (national dishes especially) before they ship.
- Each row self-checks via **`kcal_from_macros`** / **`kcal_delta`**; all but 5 dry/raw or composite rows are within ±12 kcal.

## Schema (columns)
| column | meaning |
|---|---|
| `id` | stable integer id |
| `name_tk` | Turkmen name (consumer-facing) |
| `name_ru` | Russian name (consumer-facing) |
| `category_tk` | grouping (Milli tagamlar, Çorbalar, Hamyr işler, Süýt önümleri, Içgiler, Miweler, Hozlar we çigitler, Gök-bakja, Esasy önümler, Et önümleri, Salatlar, Çalt tagamlar, Süýjülik, Goşundylar, Paketli önümler, Ýumurtga önümleri) |
| `portion_tk` | household measure, Turkmen (sany, bölek, käse, şakäse, bardak, çemçe, tarelka, porsiya) |
| `portion_ru` | household measure, Russian |
| `grams` | gram weight of that one household portion |
| `kcal` | calories per portion |
| `carb_g` / `protein_g` / `fat_g` | macros per portion |
| `source_note` | free-text provenance note |
| `serving_measure` | `g` or `ml` for the portion |
| `kcal_from_macros` | calories recomputed from macros (4/4/9) — a self-check |
| `kcal_delta` | `kcal − kcal_from_macros`; large values flag an inconsistent row |
| `kcal_per_100` / `carb_per_100` / `protein_per_100` / `fat_per_100` | normalized per-100g values |
| `source_type` | `standard_reference` / `recipe_estimate` / `dry_raw_reference` |
| `confidence` | `high` / `medium` / `low` |
| `needs_local_verification` | `yes` / `no` — local cook should confirm |
| `review_flags` | machine flags (e.g. `local_recipe_verify`, `duplicate_candidate`, `name_verify`) |
| `review_note` | human-readable note on what to check |

## Unit model
**Household measures first**, grams underneath — per the plan. The app shows "1 käse / 1 şakäse / 1 çemçe / 1 bölek / 1 sany / 1 bardak / 1 tarelka" and stores the gram weight so a user can also enter grams for precision. Portion labels were reviewed for naturalness (e.g. soups/mixed bowls now use `şakäse` = bowl, plated dishes use `tarelka` = plate; Russian labels tightened to `тарелка`/`миска`/`пиала`/`кусок`).

## How to extend
1. Add a row with the next `id`.
2. Fill both `name_tk` and `name_ru`.
3. Pick the household portion most natural for that food; weigh/estimate its grams.
4. Macros should roughly satisfy `kcal ≈ 4·carb + 4·protein + 9·fat`.
5. Mark `source_note` as `standard composition` (from a published table) or `estimate – verify portion locally`.

## Medical boundary (absolute)
The database **informs, it never advises.** No "you should eat," no good/bad food coloring, no red zones. Numbers next to a goal the user set themselves — that is the line. Never arrange food + symptom data to imply causation.

## Next steps before v1 ship
- [ ] Local cook/nutritionist review of the **84 rows where `needs_local_verification = yes`** (filter on that column first — don't re-check the high-confidence reference rows)
- [ ] Add common **packaged goods on local shelves** (needs an in-country shelf survey — values from labels)
- [ ] Expand toward a few hundred entries (keep scope bounded so it doesn't gate launch)
- [ ] Import into the app's Drift/SQLite seed table
