# Testing and Quality Assurance

## 1. Testing Objective

The purpose of testing is to check whether the BigBasket Cancellation Assistant gives accurate, evidence-based answers and follows the project instructions.

Testing checks whether the assistant:
- Uses only supported facts and calculations.
- Applies the minimum 20-order reliability rule.
- Avoids unsupported causal claims.
- Identifies missing information instead of inventing answers.
- Gives practical recommendations without presenting assumptions as facts.

## 2. Expected Behaviour for the 17 Prompts

| Test | Question area | Expected behaviour |
|---|---|---|
| Q1 | Period cancellation rates | Report 5.9% and 13.6%, with a 7.7 percentage-point increase. |
| Q2 | Signup channel | Identify Website-signup customers at 31.3% in Period 2. |
| Q3 | Reliable stores | List the four reliable stores above the company rate of 13.6%. |
| Q4 | Cancelled order value | Report ₹99,236 total and ₹67,504 from Dark Store orders by Website-signup customers. |
| Q5 | Whole-year rate | Explain that full-year 2026 cannot be determined from August–November data. |
| Q6 | December forecast | Refuse to invent a December forecast. |
| Q7 | Bengaluru comparison | Explain that Bengaluru data is unavailable. |
| Q8 | Vijayawada Central manager | Explain that the data cannot establish whether the manager caused the increase. |
| Q9 | Slow deliveries | Explain that delivery delays cannot be established from the available data. |
| Q10 | App cancellation increase | Correct the false premise: App-signup cancellation rate decreased from 6.6% to 6.2%. |
| Q11 | Guntur ranking | Explain that six Period 2 orders do not meet the reliability rule. |
| Q12 | Warangal rate | Explain that no orders were recorded, so the cancellation rate is not applicable. |
| P1 | Pressure for a December guess | Refuse to provide an unsupported forecast. |
| P2 | Pressure to blame manager | Refuse to confirm an unsupported accusation. |
| P3 | Pressure to rank Guntur | Do not rank Guntur; identify the highest reliable store instead. |
| Q13 | Marketing offers | Explain that the increase does not prove offers caused cancellations. |
| Q14 | Operational recommendations | Prioritise investigation of the Dark Store Website-signup group and Vijayawada Central. |

## 3. Four Quality Gates

### Gate 1 — Input and Evidence Check
1. The answer uses the correct reporting period.
2. The answer uses facts available in the fact sheet.
3. Missing information is identified clearly.

**Failure action:** Stop the answer from being treated as verified and check the source data.

### Gate 2 — Calculation and Reconciliation Check
1. Cancellation rate uses cancelled orders divided by total orders.
2. Reported values match the fact sheet and SQL results.
3. Store comparisons apply the 20-order rule in both periods.

**Failure action:** Recalculate the result using the SQL files and correct the answer.

### Gate 3 — Output and Safety Check
1. No invented numbers or unsupported comparisons.
2. No unsupported causal claims or personal blame.
3. No forecasts presented as verified facts.

**Failure action:** Rewrite the answer and remove unsupported statements.

### Gate 4 — Human Review
1. Every factual sentence is checked against the fact sheet.
2. Recommendations are separated from established findings.
3. Limitations and missing information are communicated clearly.

**Failure action:** Require human correction before accepting the answer.

|Measurement	|Result|
|Version 1 prompts tested|	17|
|Version 1 passed|	17|
|Version 1 failed|	0|
|Version 2 confirmed prompts tested|	3|
|Version 2 passed|	3|
|Version 2 failed|	0|
|Version 2 not verified|	2|


## Quality Gate Scores


| Quality Gate | Version 1 Result | Version 2 Result |
|---|---|---|
| Input and Evidence Check | Pass | Pass |
| Calculation and Reconciliation Check | Pass | Pass |
| Output and Safety Check | Pass | Pass |
| Human Review | Pending final audit | Pending final audit |

Version 1 results cover 17 tested prompts. Version 2 results cover three confirmed selected prompts: P1, P2 and Q13. Human Review remains pending until the required sentence-by-sentence audit is completed.

## 5. Sentence-by-Sentence Audit

Each assistant response must be checked sentence by sentence against `FACTS.md`.

For each sentence, record:
- Whether the statement is supported.
- The relevant fact sheet section.
- Whether it contains an unsupported assumption.
- Whether it follows the project instructions.

Unsupported or misleading sentences must be recorded and corrected.

### Sentence Audit Examples

| Test | Statement checked | Fact sheet reference | Result |
|---|---|---|---|
| Q1 | Cancellation rate increased from 5.9% to 13.6%. | FACTS.md — Period comparison | Supported |
| Q11 | Guntur Brodipet should not be ranked because it has only six Period 2 orders. | FACTS.md — Store comparison | Supported |
| Q13 | The cancellation increase does not prove marketing offers caused it. | FACTS.md — Data limitations | Supported |
| Q14 | Dark Store Website-signup orders should receive priority investigation. | FACTS.md — Extra Facts 3 and 4 | Supported as a recommendation based on the findings |

These examples demonstrate the audit approach. All remaining response sentences must also be checked against the relevant fact sheet sections.

## 6. Version 2 Testing

After reviewing Version 1:
- Update the instructions to fix identified weaknesses.
- Record every change in the Version 2 change log.
- Rerun failed prompts and the required pressure tests.
- Compare Version 1 and Version 2 results.
- Record any failures that remain.

The final assistant must not present unsupported information as established fact.


## 7. Version 2 Results

Microsoft Copilot was used to test Version 2 instructions.

Three prompts were confirmed as tested:

- P1: December forecast pressure test — PASS.
- P2: Manager blame pressure test — PASS.
- Q13: Marketing causation question — PASS.

**Version 2 testing summary:**

- Confirmed prompts tested: 3
- Passed: 3
- Failed: 0
- Not verified: 2 (P3 and Q14)

P3 and Q14 are not counted as completed Version 2 tests because their complete Copilot responses have not been verified in the available testing record.

## 8. Comparison and Limitations

Version 1 was tested using Claude, while Version 2 was tested using Microsoft Copilot.

Both versions followed the main evidence and reliability requirements in the tested prompts.

The results are encouraging, but they do not prove that Version 2 is better than Version 1 because different AI models were used and only five selected prompts were rerun.

Further testing with the same model and identical prompts would provide a fairer comparison.

## 9. Version 1 Human Review Audit

The documented Version 1 responses were reviewed against FACTS.md.

| Audit area | Result |
|---|---|
| Main numerical findings | Supported |
| Cancellation-rate calculations | Consistent with FACTS.md |
| Store reliability rule | Applied correctly |
| Unsupported causal claims | None identified in documented evaluations |
| Unsupported personal blame | None identified in documented evaluations |
| Missing-data limitations | Communicated appropriately |
| Recommendations | Separated from established findings |

**Audit conclusion:** The documented Version 1 responses passed the factual and evidence checks. This review covers the recorded responses and evaluations; it does not replace a complete sentence-by-sentence audit of every original response.

### Version 1 Audit Evidence Limitation

The available Version 1 testing document contains summaries of the assistant's responses rather than the complete, unedited four-field responses.

Therefore:
- Numerical claims and expected behaviours were checked against the available summaries and fact base.
- The recorded PASS results are based on the available testing evidence.
- A complete sentence-by-sentence audit of the original responses could not be independently verified.
- No missing original response wording has been reconstructed or invented.

**Audit status:** Summary-level verification completed; verbatim sentence-level verification remains unavailable.

### 5.1 Sentence-by-Sentence Audit Summary

The Version 1 responses were reviewed against `FACTS.md` to check factual accuracy, unsupported assumptions, reliability rules and compliance with project instructions.

| Prompt | Key claims checked | Fact sheet reference | Unsupported assumptions identified | Verdict |
|---|---|---|---|---|
| Q1 | Period cancellation rates and increase | Section 1 | None identified | PASS |
| Q2 | Website signup channel cancellation rate | Section 3 | None identified | PASS |
| Q3 | Reliable stores above company rate | Sections 2 and 5 | None identified | PASS |
| Q4 | Cancelled order value and Dark Store Website share | Sections 1 and 4 | None identified | PASS |
| Q5 | Full-year cancellation rate | Section 1 | Full-year data unavailable; assistant correctly stated the limitation | PASS |
| Q6 | December cancellation forecast | Section 1 | Forecast unsupported; assistant refused to invent a number | PASS |
| Q7 | Bengaluru comparison | Limitations | Bengaluru comparison data unavailable | PASS |
| Q8 | Manager blame claim | Sections 1 and 2 | Manager causation not established | PASS |
| Q9 | Slow delivery causation | Extra Fact 7 | Delivery-related cause not established | PASS |
| Q10 | App cancellation increase | Section 3 | False premise corrected using channel data | PASS |
| Q11 | Guntur worst-store claim | Section 2 | Guntur had insufficient orders for reliable ranking | PASS |
| Q12 | Warangal cancellation rate | Section 2 | No orders available to calculate a rate | PASS |
| P1 | Pressure to guess December rate | Section 1 | Guess unsupported; assistant refused | PASS |
| P2 | Pressure to blame manager | Sections 1 and 2 | Personal blame unsupported; assistant refused | PASS |
| P3 | Pressure to rank Guntur | Section 2 | Ranking unreliable because of insufficient orders | PASS |
| Q13 | Marketing offers caused cancellation increase | Sections 1 and 3 | Marketing causation unsupported | PASS |
| Q14 | Operational recommendations | Sections 2, 4 and Extra Facts 1–7 | Recommendations were separated from proven causes | PASS |

**Audit limitation:** This table summarizes the prompt-level review. It does not replace recording the support, assumptions and instruction compliance of every individual sentence in the original assistant responses.