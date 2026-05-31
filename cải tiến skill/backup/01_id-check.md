---
name: id-check
description: >
  Skill 01/17 — SCOUT Stage 2/3.
  Identifies a feasible causal identification strategy: DiD, IV, RDD,
  RCT, Matching, or Synthetic Control. This is the most critical gate —
  no valid identification means pipeline stops here.
  Output: scout_2_id.md. Call after completing skill 00_crowd.
---

# 01_id-check — ID Check

> **Skill 01/17** | Stage: SCOUT (2/3)
> ⏱ ~60 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**Xác định có identification strategy khả thi không** — đây là cổng quan trọng nhất của toàn pipeline. Nếu không qua được bước này, pipeline dừng lại.

---

## Input bắt buộc

Đọc file này TRƯỚC KHI làm bất cứ điều gì:
```
research/<tên-chủ-đề>/reports/scout_1_crowd.md
```

Nếu file không tồn tại → nói với người dùng (bằng tiếng Việt):
> *"Bạn cần chạy skill **00_crowd** trước. File kết quả của bước đó chưa có."*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Formulate the Causal Question Precisely

Help the user articulate a precise causal question of the form:
> **"Does [X] causally affect [Y] for population [Z]?"**

Common mistakes to correct:
- ❌ "The relationship between FDI and growth" → ✅ "Does FDI inflow causally increase TFP of domestic firms in Vietnam?"
- ❌ "Analyzing the impact of minimum wage" → ✅ "Does the 2024 minimum wage increase causally reduce informal employment in Vietnam?"

---

### Step 2 — Diagnose Sources of Endogeneity

Systematically identify threats:

| Threat | Diagnostic Question | Example |
|:-------|:--------------------|:--------|
| **Omitted Variable Bias (OVB)** | Is there a variable that affects both X and Y that is unobserved? | Ability → both education and wages |
| **Reverse Causality** | Can Y cause X instead? | Growth attracts FDI (not the reverse) |
| **Selection Bias** | Do units self-select into treatment non-randomly? | High-productivity firms attract FDI |
| **Measurement Error** | Is X measured with systematic noise? | Informal employment is underreported |

---

### Step 3 — Evaluate Identification Strategies

Evaluate each strategy in priority order:

**DiD (Difference-in-Differences)**
- Requires: A policy change/event affecting one group (treated) but not another (control).
- Key check: Is there plausibly parallel pre-treatment trends?
- Data: Panel with pre/post observations. If staggered → need Callaway-Sant'Anna (2021).

**IV (Instrumental Variables)**
- Requires: An instrument Z that affects X (Relevance) but does NOT affect Y except through X (Exclusion Restriction).
- Key check: Can we credibly argue the exclusion restriction? Expected F-stat > 10?
- Classic examples: Rainfall IV, Bartik instrument, distance to institutions.

**RDD (Regression Discontinuity Design)**
- Requires: A specific cutoff rule determining treatment (exam score, age threshold, income limit).
- Key check: Can individuals precisely manipulate their position around the cutoff? → Use McCrary (2008) density test.
- Avoid high-degree polynomial; prefer local linear with optimal bandwidth (CCT).

**RCT (Randomized Controlled Trial)**
- Best for: Field experiments with institutional partnerships and funding.
- Reality check: Usually not feasible for an ECR without grants.

**Matching / PSM**
- Use ONLY as a last resort when no instrument/cutoff exists.
- Weakness: Only controls observables. Cannot eliminate unobservable confounders.
- If used: Prefer Coarsened Exact Matching (CEM) over PSM.

**Synthetic Control**
- Best for: Single treated unit (province, country), long panel, many potential controls.

---

### Step 4 — Data Feasibility Check

For the chosen strategy, assess:
- What data is required? (panel/cross-section/time-series)
- What specific dataset can provide it? (VHLSS, WB WDI, CPS, GSO, etc.)
- Can it be accessed within **4 weeks**? At what cost?
- Any major quality concerns (missing years, proxy variables)?

---

### Step 5 — Verdict

| Verdict | Condition |
|:--------|:----------|
| 🟢 **CLEAR PATH** | Strategy is credible + data is accessible |
| 🟡 **POSSIBLE** | Strategy exists but one key assumption needs verification |
| 🔴 **NO CLEAN ID** | Cannot find a credible strategy |

**🔴 If NO CLEAN ID — STOP the pipeline.** Present user with 3 options:
1. Revise the research question to one that has a natural experiment.
2. Pivot to a descriptive/forecasting study (no causal ID needed, but lower contribution).
3. Identify a different context/country where a natural experiment exists.

---

### Step 6 — Generate Output Files

**`scout_2_id.md`** (English):
```markdown
# ID Check: [Topic]
Date: [YYYY-MM-DD]

## Causal Question
"Does [X] causally affect [Y] among [population Z]?"

## Endogeneity Diagnosis
- Primary concern: [OVB / Reverse causality / Selection / Measurement error]
- Mechanism: [Explain specifically why this is a problem here]

## Identification Strategy: [DiD / IV / RDD / Matching / SC / RCT]

### Intuition
[Why this strategy works here — 2-3 plain-language sentences]

### Key Assumption
[State the main assumption + justify why it is plausible in this context]

### Data Required
| Variable | Source | Availability | Notes |
|:---------|:-------|:-------------|:------|
| Treatment | [...] | [Yes/Partial/No] | [...] |
| Outcome | [...] | [...] | [...] |
| Instrument / Running var | [...] | [...] | [...] |

### Potential Threats
1. [Threat]: [How to address in robustness checks]
2. [Threat]: [How to address]

## Verdict: [🟢 CLEAR PATH / 🟡 POSSIBLE / 🔴 NO CLEAN ID]
Reason: [...]
Next step: [...]
```

**`scout_2_id_v.md`** (Vietnamese) — same structure, fully translated.

---

### Step 7 — Update `_index.md`

Change skill 01 from ⬜ → ✅. Fill in the "Identification Strategy" field in the header.

---

## Self-check (Trước khi sang skill 02)

- [ ] Câu hỏi nhân quả đã ở dạng "X → Y trong bối cảnh Z" chưa?
- [ ] Đã xác định được nguồn endogeneity cụ thể chưa?
- [ ] Đã chọn được 1 strategy cụ thể (không phải "có thể dùng DiD hoặc IV") chưa?
- [ ] Đã list được nguồn dữ liệu cụ thể cho mỗi biến chính chưa?
- [ ] Verdict đã rõ ràng chưa?

---

## 🔴 Cờ đỏ — Dừng ngay nếu

- Không tìm được natural experiment / valid instrument / credible cutoff
- Dữ liệu cần thiết không thể tiếp cận trong 4 tuần
- Câu hỏi bản chất chỉ là descriptive (không có counterfactual rõ ràng)

---

## Ví dụ mẫu

**Chủ đề:** Minimum wage & employment — Vietnam

```
Causal Question:
"Does the 2024 regional minimum wage increase causally shift workers
from formal to informal employment in Vietnam?"

Endogeneity: Selection — provinces setting higher MW may already
have stronger labor markets (reverse causality).

Strategy: Staggered DiD
Intuition: Exploit variation in MW increases across provinces over
time. Compare formal/informal employment transitions in provinces
with large vs. small MW increases before and after the policy,
controlling for province and year fixed effects.

Key Assumption: Parallel trends — absent the MW change, employment
would have followed similar trends across province groups.

Data: VHLSS (Vietnam Household Living Standards Survey) — public,
GSO, biennial. 2-year collection cycle may limit power.

Verdict: 🟢 CLEAR PATH
```

---

## Chuyển tiếp

> ✅ Xong skill 01 — ID Check.
> **Bước tiếp theo:** Gọi skill **02_papers**
> *"Identification strategy đã rõ. Bây giờ chúng ta tìm 5–7 bài báo nền tảng cho chủ đề này."*
