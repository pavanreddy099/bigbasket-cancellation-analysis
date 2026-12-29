# Management Memo

**To:** Sridevi Gadde, Head of Operations  
**Subject:** BigBasket Order Cancellation Analysis – August to November 2026

## 1. Decision

We need to investigate Dark Store Website orders because their cancellation rate reached 47.6% in Period 2. Vijayawada Central also requires attention because its cancellation rate increased from 4.4% to 28.0%.

## 2. What the data supports

The data shows that the overall cancellation rate increased from 5.9% in Period 1 to 13.6% in Period 2. Dark Store Website orders recorded 80 cancellations, resulting in ₹67,504 in lost value. Vijayawada Central also recorded a high cancellation rate of 28.0% during Period 2.

## 3. What it cannot tell

The available dataset does not contain payment method details, precise customer and store location information, or customer feedback and cancellation reasons. Therefore, we cannot confidently identify whether payment failures, delivery distance or customer experience contributed to the increase in cancellations.

## 4. Trust and review

This analysis is supported by a systematic data-cleaning process, including duplicate removal, handling invalid order values, checking missing values and standardising inconsistent data. The cleaned dataset was then analysed step by step using SQL. The final SQL results were reconciled with the cleaned dataset to improve reliability.

## 5. Next check

BigBasket should investigate payment failures, collect and analyse customer feedback, and improve communication between customers and stores. Special attention should be given to Dark Store Website operations and cancellation patterns at Vijayawada Central. Website performance, inventory availability and operational records should also be reviewed to identify the actual reasons for cancellations.