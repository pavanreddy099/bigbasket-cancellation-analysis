## Primary Decision

Prioritise investigating cancellations among customers registered through the Website sign-up channel at Dark Stores. In Period 2, this group recorded 80 cancellations among 168 orders (47.6%) and contributed ₹67,504 (68.0%) of the total cancelled order value.

This is an investigation priority, not proof that the website caused the cancellations.

## Assumptions and Decisions

| Area | Decision / Assumption | Reason |
|---|---|---|
| Duplicate records | Keep one record per order_id. | Follow the project cleaning rule. |
| Invalid order values | Quarantine blank, negative and above ₹1,00,000 values. | Prevent invalid values from affecting analysis. |
| Missing customer IDs | Retain 54 blanks. | They represent unregistered buyers. |
| Missing delivery dates | Retain 162 blanks. | They correspond to cancelled orders. |
| Invalid ratings | Convert values outside 1–5 to null. | Keep only valid ratings. |
| Small groups | Do not rank groups with fewer than 20 orders in a period. | Avoid unreliable comparisons. |
| Website sign-up | Treat Website as a customer sign-up channel, not proof of the order-placement channel. | The dataset records sign-up channel. |
| Causation | Do not claim that website issues, offers or store management caused cancellations. | The dataset does not contain evidence establishing these causes. |
| Management action | Investigate high-cancellation groups before taking corrective action. | Observed patterns identify areas for review, not confirmed causes. |