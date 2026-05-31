---
name: id-check
skill_number: "02/20"
stage: SCOUT (2/3)
description: >
  Skill 02/20 — SCOUT Stage 2/3. CRITICAL GATE.
  Identifies a feasible causal identification strategy: DiD, IV, RDD,
  RCT, Matching, or Synthetic Control. If no clean ID exists, pipeline
  stops and agent proposes specific alternative research questions.
  Output: scout_2_id.md + scout_2_id_v.md.
  Call after Skill 01 (Crowd Check) with GO or CAUTION verdict.
dependencies:
  - reports/scout_1_crowd.md (verdict must be GO or CAUTION)
next_skill: "03_papers"
---

# Skill 02 — ID Check (Kiểm tra identification strategy)

> **Skill 02/20** | Stage: SCOUT (2/3)
> ⏱ ~60 phút
> 📖 Đọc trước: `AGENTS.md`
> ⚠️ **Đây là cổng quan trọng nhất. Không qua được đây, pipeline dừng lại.**

---

## Nhiệm vụ duy nhất

**Xác định có identification strategy khả thi không.** Không phải "có thể dùng DiD" — mà phải là "DiD với nguồn variation cụ thể là X, so sánh nhóm Y với nhóm Z, trong khoảng thời gian T."

---

## Input bắt buộc

```
reports/scout_1_crowd.md   ← Verdict phải là GO hoặc CAUTION
```

Nếu verdict là NO-GO → nhắc người dùng quay lại Skill 01 chọn topic khác.

---

## Core Logic (AI Reasoning in English)

### Step 1 — Formulate the Precise Causal Question

Help the user state the research question in the exact form:
> **"Does [Treatment X] causally affect [Outcome Y] for [Population Z] in [Context]?"**

Correct common mistakes before proceeding:
- ❌ "The relationship between FDI and growth" → ✅ "Does FDI inflow causally increase TFP of domestic firms in Vietnamese manufacturing provinces?"
- ❌ "Analyzing the impact of minimum wage" → ✅ "Does the regional minimum wage increase causally shift workers from formal to informal employment in Vietnam?"
- ❌ "Climate change and migration" → ✅ "Does a 1°C increase in average temperature causally increase net out-migration from rural communes in Vietnam's Mekong Delta?"

### Step 2 — Diagnose Endogeneity Threats

Systematically identify threats. For each one found, state the specific
mechanism — not just the label:

| Threat | Diagnostic Question | Example for this topic |
|:-------|:--------------------|:-----------------------|
| **OVB** | Is there an unobserved variable affecting both X and Y? | [Specific confound in this context] |
| **Reverse Causality** | Can Y cause X instead of X causing Y? | [Specific reverse channel] |
| **Selection Bias** | Do units self-select into treatment non-randomly? | [Specific selection mechanism] |
| **Measurement Error** | Is X measured with systematic noise? | [Specific measurement issue] |

### Step 3 — Evaluate Identification Strategies (Priority Order)

Evaluate each strategy in order. Stop at the first one that is credible
for this specific topic and data context.

---

**DiD (Difference-in-Differences)**
- Requires: A policy/event that affects one group but not another, with pre-treatment observations for both.
- Key check: Is there a plausible parallel trends argument? Why would treated and control groups have followed similar trends absent the treatment?
- Staggered adoption? → Must use Callaway-Sant'Anna (2021) or Sun-Abraham (2021). Never use TWFE alone with staggered timing.

**IV (Instrumental Variables)**
- Requires: An instrument Z that (1) strongly predicts X [Relevance] and (2) affects Y ONLY through X [Exclusion Restriction].
- Key check: Can the exclusion restriction be argued credibly in this context? Expected first-stage F-stat > 10?
- Classic instruments: Rainfall, Bartik shift-share, distance to institutions, historical migration networks.
- If exclusion restriction is not credibly arguable → do NOT proceed with IV.

**RDD (Regression Discontinuity Design)**
- Requires: A specific numerical cutoff that determines treatment assignment.
- Key check: Can units precisely manipulate their position around the cutoff? → Test with McCrary (2008) density test.
- Recommendation: Always use local linear regression with CCT bandwidth. Avoid high-degree polynomials.

**Synthetic Control**
- Best for: Single treated unit (one province, one country), long pre-treatment panel, many potential control units.

**Matching / PSM**
- Use ONLY as last resort when no instrument, cutoff, or policy variation exists.
- Critical limitation: Only controls for observables. Cannot eliminate unobservable confounders.
- If used: Prefer Coarsened Exact Matching (CEM) over PSM.

**RCT**
- Only if user already has a partnership with an implementing organization and funding.
- Do not recommend for a typical PhD student without these resources.

---

### Step 4 — Data Feasibility Pre-Check

For the chosen strategy, answer:
1. What specific dataset provides Treatment X? Is it accessible within 4 weeks?
2. What specific dataset provides Outcome Y? Is it accessible within 4 weeks?
3. What is the unit of observation and time period needed?
4. Any immediate red flags about data quality or coverage?

This is a preliminary check only — full data assessment happens in Skill 09.

### Step 5 — Verdict

| Verdict | Condition |
|:--------|:----------|
| 🟢 **CLEAR PATH** | Strategy is credible + data preliminarily accessible |
| 🟡 **POSSIBLE** | Strategy exists but one key assumption needs empirical verification |
| 🔴 **NO CLEAN ID** | Cannot find a credible identification strategy |

---

### 🔴 If NO CLEAN ID — STOP and present specific alternatives

Do NOT simply say "no identification strategy found." Generate 3 specific
alternative research questions within the same broad field, each with:
- A revised causal question (X → Y in context Z)
- The identification strategy that would work for it
- The specific source of variation that makes it credible
- A preliminary data feasibility assessment

Example for "FDI → productivity (no valid IV found)":
1. "Does FDI entry in a province causally increase wages of workers at domestic firms nearby?" → DiD: exploit timing of FDI plant openings across provinces → VHLSS + FIA data
2. "Does the 2015 Investment Law reform causally change FDI composition across industries?" → RDD around the law change date → enterprise survey data
3. "Does proximity to export processing zones causally increase female labor force participation?" → Geographic RDD: compare communes just inside vs. outside EPZ radius → population census

### Step 6 — Generate Output Files

**`reports/scout_2_id.md`** (English):
```markdown
# ID Check: [Topic]
Date: [YYYY-MM-DD]

## Causal Question
"Does [X] causally affect [Y] among [Z] in [context]?"

## Endogeneity Diagnosis
| Threat | Present? | Mechanism in this context |
|:-------|:---------|:--------------------------|
| OVB | Yes/No | [Specific confound] |
| Reverse Causality | Yes/No | [Specific channel] |
| Selection Bias | Yes/No | [Specific mechanism] |
| Measurement Error | Yes/No | [Specific issue] |

## Chosen Identification Strategy: [DiD / IV / RDD / SC / Matching]

### Source of Identifying Variation
[What changes, for whom, and when — in one precise sentence]

### Intuition
[Why this variation allows us to isolate causality — 2–3 plain sentences,
no jargon]

### Key Assumption
[The single most critical assumption] — Plausible because: [specific
contextual argument]

### Data Required
| Variable | Role | Preliminary Source | Accessible? |
|:---------|:-----|:-------------------|:------------|
| [Y] | Outcome | [Dataset] | [Yes/Partial/Unknown] |
| [X] | Treatment | [Dataset] | [Yes/Partial/Unknown] |
| [Z] | Instrument/Running Var | [Dataset] | [Yes/Partial/Unknown] |

### Potential Threats
1. [Threat]: [How to address in robustness checks]
2. [Threat]: [How to address]

## Verdict: [🟢 CLEAR PATH / 🟡 POSSIBLE / 🔴 NO CLEAN ID]
**Reason:** [Specific justification]
**Next step:** [What to do — proceed or revise]
```

**`reports/scout_2_id_v.md`** (Vietnamese) — same structure, fully translated.

### Step 7 — Update _index.md

- Change Skill 02 from ⬜ → ✅.
- Fill in "Identification Strategy" field in the Header table.
- If 🔴: add to Active Warnings and list the 3 alternatives.

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**

```
🔬 Kết quả ID Check cho: "[causal question]"

⚠️  Nguồn endogeneity chính: [OVB / Reverse causality / Selection]
    Cơ chế cụ thể: [1 câu giải thích]

📐 Identification Strategy được đề xuất: [DiD / IV / RDD / ...]
    Nguồn variation: [1 câu mô tả cụ thể]
    Giả thuyết then chốt: [1 câu]

📊 Dữ liệu sơ bộ:
    Y ([outcome]): [dataset] — [accessible/unknown]
    X ([treatment]): [dataset] — [accessible/unknown]

🎯 Verdict: [🟢 CLEAR PATH / 🟡 POSSIBLE / 🔴 NO CLEAN ID]

[Nếu 🔴: trình bày 3 alternatives cụ thể]

Bạn có muốn điều chỉnh gì không, hay tôi tiến hành lưu file?
```

**STEP D — COMMIT & HANDOFF:**

> *"✅ Xong Skill 02 — ID Check.*
> *Bước tiếp theo: **Skill 03 — Key Papers** — tìm 5–7 bài báo nền tảng cho hướng nghiên cứu này."*

---

## Self-check

- [ ] Causal question is in the form "Does X causally affect Y among Z in context"?
- [ ] At least 2 endogeneity threats diagnosed with specific mechanisms (not just labels)?
- [ ] Chosen strategy has a specific source of variation named (not just "we use DiD")?
- [ ] Key assumption stated and given a contextual plausibility argument?
- [ ] If staggered DiD: Callaway-Sant'Anna flagged as required method?
- [ ] If 🔴: 3 specific alternatives generated with ID paths?
- [ ] Both output files written to `reports/`?
- [ ] `_index.md` updated with identification strategy?
