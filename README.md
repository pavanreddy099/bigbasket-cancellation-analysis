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
├── generate_data.py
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

## Run Order

1. Review `CLEANING.md` to understand the cleaning process.
2. Review `FRAMING.md` for the business problem and analysis definitions.
3. Execute SQL files 01 to 07 in order.
4. Execute `08_extra_facts.sql` for additional investigation.
5. Review `FACTS.md` for the verified findings.
6. Review `TESTING.md` and the assistant folder for assistant testing and improvements.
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

The available data does not establish the exact reasons behind cancellations. It does not contain cancellation reasons, website error records, marketing offer exposure or manager-level dispatch records.

Additional information such as customer feedback, payment failures, delivery partner availability, product availability, website performance and weather conditions would help further investigation.

Therefore, the findings identify cancellation patterns and investigation priorities, but do not establish causation or individual responsibility.

## Data Privacy

Raw order data, the SQLite database and intermediate working files should remain local and must not be committed to a public repository. Review all files before pushing to GitHub.

## Final Recommendation

Prioritise an investigation of Dark Store Website-signup customers and Vijayawada Central. Review website performance, customer feedback, payment failures and store-level dispatch records before implementing corrective actions.

The available analysis identifies patterns but does not prove the cause of cancellations or establish individual responsibility.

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

## SQL Validation – Five Checks

The following checks were used to verify SQL queries 02 to 05 against the project fact base.

| Check | SQL file | Validation performed | Expected result |
|---|---|---|---|
| 1 | `02_by_store.sql` | Checked the reliable-store threshold in both periods. | Only stores with at least 20 orders in each period are ranked. |
| 2 | `02_by_store.sql` | Checked stores below the reliability threshold, including stores with no orders. | Guntur Brodipet has only 6 Period 2 orders; Warangal Hanamkonda has no orders. Neither is ranked. |
| 3 | `03_by_channel.sql` | Checked channel results for both periods and the treatment of unregistered orders. | Website, App and Referral are reported separately. Unregistered orders remain included as a labelled non-channel group and are not ranked as a channel. |
| 4 | `04_by_store_type_channel.sql` | Checked cancellation rates by store type, channel and period. | Period 2 Dark Store Website-signup orders: 80 cancellations out of 168 orders (47.6%). Retail Outlet Website-signup orders: 6 out of 107 (5.6%). |
| 5 | `05_vs_company.sql` | Checked reliable Period 2 stores against the overall cluster cancellation rate. | Cluster rate is 13.6%. Four reliable stores are above it: Banjara Hills Hub, Gachibowli Hub, Vijayawada Central and Visakhapatnam MVP Colony. |

All five checks are based on the verified results documented in `FACTS.md`.

## Three Key Business Insights

### 1. Where the cancellation increase sits
The overall cancellation rate increased from 5.9% in Period 1 to 13.6% in Period 2, a rise of 7.7 percentage points. The strongest channel-level change was among Website-signup customers, whose cancellation rate increased from 3.9% to 31.3%.

### 2. Correcting the wrong blame
Vijayawada Central recorded the largest increase among reliable stores, rising from 4.4% to 28.0%. However, the data does not establish that its manager caused the increase. Dark Store Website-signup cancellations also require investigation.

### 3. Important analytical limitation
The dataset does not contain cancellation reasons, website error records, marketing offer exposure or manager-level dispatch records. Therefore, the analysis identifies patterns but cannot establish their causes.
