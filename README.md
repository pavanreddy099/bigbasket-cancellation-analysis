# BigBasket Cancellation Analysis

## Project Structure

```text
bigbasket-cancellation-assistant/
│
├── sql/
│   ├── 01_periods.sql
│   ├── 02_by_store.sql
│   ├── 03_by_channel.sql
│   ├── 04_by_store_type_channel.sql
│   ├── 05_vs_company.sql
│   ├── 06_never_ordered.sql
│   ├── 07_high_spenders.sql
│   └── 08_extra_facts.sql
│
├── assistant/
│   ├── instructions_v1.md
│   ├── instructions_v2.md
│   ├── transcripts_v1.md
│   ├── transcripts_v2.md
│   └── v2_change_log.md
│
├── CLEANING.md
├── FRAMING.md
├── FACTS.md
├── TESTING.md
├── MEMO.md
├── DECISIONS.md
├── AI_LOG.md
├── CANNOT_ANSWER.md
├── REVIEW_ANSWERS.md
├── results.json
├── .gitignore
└── README.md
```

## Project Objective

This project analyses BigBasket order cancellations across stores in Telangana and Andhra Pradesh. It compares cancellation performance between two periods and investigates which store and customer-channel groups need further operational review.

The analysis is prepared for Sridevi Gadde, Head of Operations.

## Analysis Periods

- **Period 1:** 1 August 2026 to 30 September 2026.
- **Period 2:** 1 October 2026 to 30 November 2026.

## Tools Used

- Microsoft Excel Power Query for data cleaning.
- SQL and SQLite for data analysis.
- Visual Studio Code for project documentation and SQL files.
- ChatGPT for analytical guidance and testing support.
- Microsoft Copilot for Version 2 assistant testing.

## Run Order

1. Review `CLEANING.md` to understand the cleaning process.
2. Review `FRAMING.md` for the business problem and analysis definitions.
3. Execute SQL files 01 to 07 in order.
4. Execute `08_extra_facts.sql` for additional investigation.
5. Review `FACTS.md` for the verified findings.
6. Review `TESTING.md`, `assistant/instructions_v1.md`, `assistant/instructions_v2.md` and the assistant transcripts to understand testing and improvements.
7. Read `MEMO.md` for the final operational recommendation.

## Important Business Rules

- Duplicate orders are identified using `order_id`; one record is retained.
- Invalid order values are quarantined.
- Cancellation rate is calculated as cancelled orders divided by total orders, multiplied by 100.
- Stores must have at least 20 orders in each period to qualify for reliable comparison.
- Small-volume stores must not be ranked.
- Missing information must not be replaced with invented assumptions.
- Correlation does not prove causation.

## Data Limitations

The available data does not establish the exact reasons behind cancellations. Additional information such as customer feedback, payment failures, delivery partner availability, product availability, website performance and weather conditions would help further investigation.

## Data Privacy

Raw order data, the SQLite database and intermediate working files should remain local and must not be committed to a public repository. Review all files before pushing to GitHub.

## Final Recommendation

Investigate Dark Store Website orders and Vijayawada Central as priority areas for further review. The available analysis identifies patterns but does not prove the cause of cancellations or establish individual responsibility.

## Assistant Guardrails

| Situation | Required behaviour |
|---|---|
| Invented numbers | Never create unsupported figures. |
| Computed numbers | Use verified SQL results and stated formulas. |
| Causal wording | Do not claim a cause without supporting evidence. |
| Small groups | Do not rank stores below the 20-order threshold in either period. |
| Dates outside the data | State that the available data does not cover those dates. |
| Forecasts | Do not present unsupported forecasts as facts. |
| Blaming a person | Do not assign individual responsibility without evidence. |
| Unknown entities | Do not invent stores, customers or other entities. |
| False premises | Correct incorrect assumptions using verified findings. |

## Four Quality Gates

| Gate | Checks | Failure action |
|---|---|---|
| Input check | Required columns exist; data types are correct; missing and invalid values are checked. | Stop analysis and correct or document the input issue. |
| Reconciliation | Total orders match; delivered and cancelled counts match; order-value totals reconcile. | Investigate differences before proceeding. |
| Output check | Figures match FACTS.md; rates use the correct denominator; small groups are not ranked. | Correct the response before release. |
| Human review | Check unsupported claims; check causal language; check recommendations against available evidence. | Reject or revise the response before submission. |

## Testing Summary

- Version 1: 17 prompts tested, 17 passed.
- Version 2: 3 confirmed prompts tested, 3 passed.
- Version 2: 2 prompts not verified (P3 and Q14).
- Human review limitations are documented in TESTING.md.

## Key Findings

- Overall cancellation rate increased from **5.9% in Period 1 to 13.6% in Period 2**, an increase of 7.7 percentage points.
- Website-signup customer orders had a cancellation rate of **31.3% in Period 2**, compared with 3.9% in Period 1.
- Dark Store Website-signup orders had a **47.6% cancellation rate** in Period 2.
- These orders accounted for **₹67,504**, or 68% of the total cancelled order value in Period 2.
- Vijayawada Central recorded a **28.0% cancellation rate** in Period 2.
- Four reliable stores were above the company cancellation rate of 13.6%.

These findings identify areas for further investigation. They do not establish the causes of cancellations.

