# Business Problem Framing

## 1. Problem Statement

BigBasket's Telangana and Andhra Pradesh store cluster experienced an increase in order cancellations between August–September 2026 and October–November 2026.

The objective of this project is to identify where cancellation rates increased, compare performance across stores, cities and order channels, and determine which business assumptions are supported by the available data.

The analysis will help the Head of Operations make evidence-based decisions without incorrectly blaming a particular store, employee or team.

## 2. Main Business Question

**Where did order cancellation rates increase between Period 1 (August–September 2026) and Period 2 (October–November 2026), and which stores or order channels contributed most to the increase?**

## 3. Hypotheses and Testing Plan

| ID | Hypothesis | Columns required | How it will be tested |
|---|---|---|---|
| H1 | Cancellation rates differ across stores between the two periods. | store_code, order_date, status | Compare store-wise cancellation rates across both periods. |
| H2 | Customer sign-up channel is associated with order cancellation rates. | customer_id, signup_channel, status, order_date | Compare cancellation rates by customer sign-up channel, while treating the result as an association rather than proof of the order-placement channel. |
| H3 | Dark-store website-signup orders contribute significantly to cancelled order value. | store_type, signup_channel, order_value, status, order_date | Calculate cancelled order value for dark-store website-signup orders. |
| H4 | Order value is associated with cancellation behaviour. | order_value, status | Compare cancellation rates across order-value ranges. |
| H5 | Delivery delays or manager performance are responsible for cancellations. | delivery_date, manager, status | These causes cannot be confirmed because promised delivery times, cancellation reasons and manager-level dispatch records are unavailable. |
These causes cannot be confirmed using the available columns. Delivery dates alone do not establish delays, and manager-level dispatch records and cancellation reasons are unavailable.
### Hypothesis Limitations

The available data can identify associations and differences, but it cannot prove the reasons behind customer cancellations. In particular, delivery delays and manager responsibility cannot be established without additional operational records.

