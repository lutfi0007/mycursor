# NumeriQ

Malaysia-first bilingual (BM/EN) Math mastery app for **Prasekolah → Standard 3**.

Working product name: **NumeriQ**  
Brand shortlist (not renamed in MVP): Aras / Sifir / Punca

This repository previously held only a stub README; the Flutter app lives in [`numeriq/`](./numeriq/) (or this folder when opened as the app root).

## Run

```bash
cd numeriq   # if you are at the repo root
flutter pub get
flutter run -d linux    # or -d chrome / iOS / Android
```

Tests:

```bash
flutter test
flutter analyze
```

**Assumption:** Flutter 3.27+ / Dart 3.6+. No Nest/Postgres API ships in this repo for MVP — sync is a local outbox stub.

## What shipped (MVP vertical slice)

1. Onboarding + PDPA-oriented parental consent stub + multi-profile create/switch + BM/EN toggle  
2. Home continue card + topic map for Prasekolah–Std 3 (seeded outline)  
3. Lesson player with hooks, MCQ / multi-select / tap-count / bar-split manipulatives, hints, feedback  
4. Deep sample: **Std 3 Equal parts** (`P3.FRAC.EQUAL.01`) + interactive Prasekolah counting + unit-fraction stub  
5. End-of-topic probes → rolling mastery (≥80%, window 8, min 4) → Level Up / Catch Up / Challenge Me  
6. XP + streak (age-tuned)  
7. Parent dashboard (PIN stub `1234`): minutes, sessions, mastery chips, recommendations  
8. Offline SQLite (Drift) progress + sync outbox placeholder  
9. Accessibility: dyslexia-friendly font option, TTS stub, high contrast, reduce motion, slower pace; color-blind-safe status colors  

## Deferred to Phase 2

- Teacher portal, class codes, CMS web UI  
- Full Std 4–6 / secondary depth; SPM banks  
- Real TTS / FCM / CDN pack delivery / Nest sync API  
- Paid IAP, Chinese/Tamil UI, social features  
- Educator-signed DSKP lock for every node (MVP ships **review patterns** + sample structure)

## Architecture sketch

```
Flutter (Riverpod + go_router)
  ├─ Content engine (JSON packs) — subject-agnostic TopicNode → Lesson → Items
  ├─ MasteryEngine — rolling accuracy + adaptive branch
  ├─ Drift/SQLite — profiles, node_progress, session_logs, sync_outbox
  └─ SyncStub — enqueue locally; drain when “online”
```

Content pack path: `assets/content/math_pack_v1/`

```
SubjectPack → Strand → TopicNode → Lesson blocks → ItemBank
                 ↘ prerequisites
                 ↘ glossary BM/EN
                 ↘ misconception tags
```

## Content JSON schema (authors)

### `manifest.json`

| Field | Type | Notes |
|-------|------|--------|
| `packId` | string | e.g. `math_pack_v1` |
| `subject` | string | `math` (future: science, …) |
| `version` | string | semver |
| `title` | `{en,ms}` | localized |
| `bands` | string[] | `prasekolah`,`std1`,`std2`,`std3` |

### `topic_map.json` node

| Field | Type | Notes |
|-------|------|--------|
| `id` | string | e.g. `P3.FRAC.EQUAL.01` |
| `band` | string | app band |
| `strand` | string | curriculum strand |
| `title` / `objective` | `{en,ms}` | bilingual |
| `estimateMinutes` | int | 3–7 |
| `prerequisites` | string[] | node ids |
| `lessonAsset` | string | relative path under pack |
| `depth` | string | `deep` \| `stub_interactive` \| `stub` |
| `glossary` | `{ms,en}[]` | optional |
| `misconceptions` | string[] | optional tags |

### Lesson file

| Field | Type | Notes |
|-------|------|--------|
| `nodeId` | string | must match map |
| `analogy` | `{en,ms}` | local hook |
| `blocks[]` | object | ordered lesson flow |
| `blocks[].type` | string | `hook`,`concept_model`,`guided_try`,`independent_practice`,`exit_ticket` |
| `blocks[].item` / `items` | Item | interactive payload |
| `wrapTips.learned` / `review` | `{en,ms}` | results screen |

### Item types (MVP renderers)

| `type` | Scoring |
|--------|---------|
| `mcq` / `explain_choice` | `correctId` |
| `multi_select` | `correctIds` |
| `tap_count` | `targetCount` |
| `bar_split` | `{parts, fraction}` vs `parts` + `correctFraction` |

Educator review gate (PRD): production lock needs DSKP mapping + two-educator approval. MVP content is labeled sample/pattern under assumption **A1**.

## Product assumptions (labeled)

See PRD `docs/numeriq-prd.md` in the Project Library: A1–A9 (DSKP pending validation, BM/EN launch pair, Android-first devices, offline-first, parent-owned accounts, freemium later, mastery ≥80%, temporary brand name).
