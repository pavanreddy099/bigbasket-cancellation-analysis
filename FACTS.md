# BigBasket Cancellation Analysis – Key Facts

## 1. Overall Cancellation Trend

- Period 1 (August–September 2026): 700 orders, 41 cancelled.
- Period 1 cancellation rate: 5.9%.

- Period 2 (October–November 2026): 887 orders, 121 cancelled.
- Period 2 cancellation rate: 13.6%.

- Cancellation rate increased by 7.7 percentage points.
- Total cancellation value increased from ₹34,250 to ₹99,236.

## 2. Store-wise Cancellation Analysis

- Seven stores met the minimum reliability requirement of 20 orders in both periods.
- Vijayawada Central recorded the largest cancellation-rate increase among reliable stores.
- Its cancellation rate increased from 4.4% in Period 1 to 28.0% in Period 2.
- This represents an increase of 23.6 percentage points.
- Gachibowli Hub increased from 4.5% to 17.9%.
- Visakhapatnam MVP Colony increased from 4.1% to 19.1%.
- Visakhapatnam Gajuwaka improved from 8.9% to 5.7%.

**Reliability note:** Guntur Brodipet and Warangal Hanamkonda were excluded from store rankings because they did not meet the minimum order requirement. Guntur Brodipet opened on 26 October 2026, while Warangal Hanamkonda opened on 20 November 2026.

## 3. Channel-wise Cancellation Analysis

- App cancellation rate decreased from 6.6% in Period 1 to 6.2% in Period 2.
- Referral cancellation rate decreased from 6.0% to 5.5%.
- Website cancellation rate increased significantly from 3.9% to 31.3%.
- Website cancellation rate increased by 27.4 percentage points.
- Unregistered orders were analysed separately because they had no matching customer signup channel.

**Business observation:** Website signup customers showed a significant increase in cancellations during Period 2.

**Further investigation required:** Website request-processing delays, network connectivity, server performance, payment failures and order-processing logs should be examined before identifying the cause. The current dataset does not establish why cancellations increased.

## 4. Store Type and Channel Analysis

- Dark Store Website cancellation rate increased from 5.6% in Period 1 to 47.6% in Period 2.
- Retail Outlet Website cancellation rate increased from 1.2% to 5.6%.
- Dark Store Website cancellations increased by 42.0 percentage points.
- Retail Outlet Website cancellations increased by 4.4 percentage points.
- The increase was considerably higher in the Dark Store Website group.

**Business observation:** The Dark Store Website group requires focused investigation.

**Further investigation required:** Product availability, picking, packing, fulfilment and delivery processes should be reviewed. The current dataset does not establish the cause of the increase.

## 5. Stores Above the Company Cancellation Rate

- The company-wide Period 2 cancellation rate was 13.6%.
- Four reliable stores recorded cancellation rates above the company rate.
- Banjara Hills Hub recorded 15.7%.
- Gachibowli Hub recorded 17.9%.
- Vijayawada Central recorded 28.0%.
- Visakhapatnam MVP Colony recorded 19.1%.

**Business observation:** Vijayawada Central had the highest cancellation rate among these four stores.

**Reliability note:** Only stores with at least 20 orders in both periods were considered.

## 6. Registered Customers Who Never Ordered

- BigBasket had 420 registered customers.
- 373 customers placed at least one order.
- 47 registered customers never placed an order.
- These 47 customers represent a potential opportunity for customer activation.

**Business recommendation:** Investigate why these customers have not made their first purchase. Consider targeted introductory offers and improvements to the first-order experience.

**Limitation:** The available dataset does not explain why these customers never ordered.

## 7. High-Spending Customers

- 365 registered customers had at least one delivered order.
- Average delivered spending per customer was ₹3,149.15.
- 159 customers had total delivered spending above this average.
- Individual customer spending was calculated before finding the overall average.

**Business observation:** These 159 customers represent a potential high-value customer segment.

**Business recommendation:** BigBasket could consider loyalty points, personalised discounts, membership benefits and relevant product recommendations to encourage repeat purchases.

**Limitation:** Spending above average does not necessarily indicate customer loyalty or guarantee future purchases.


### Extra Fact 1:Average Website Orders per Reliable Dark Store

- Four Dark Stores met the minimum reliability requirement.
- Average Website orders per reliable Dark Store increased from 35.75 in Period 1 to 40.50 in Period 2.
- This represents an increase of 4.75 orders per store.

**Business observation:** Average Website order volume increased across the four reliable Dark Stores, while Website cancellation rates also increased significantly.

### Extra Fact 2: Vijayawada Central Channel Split

- Website orders remained unchanged at 62 in both periods.
- Other channels and unregistered orders increased from 28 to 63.
- Total orders increased from 90 in Period 1 to 125 in Period 2.
- Vijayawada Central cancellation rate increased from 4.4% to 28.0%.

**Business observation:** The increase in cancellations cannot be explained simply by an increase in Website order volume.

**Further investigation required:** Review store operations, order fulfilment, payment failures and delivery processes to identify possible reasons.

### Extra Fact 3: Period 2 Dark Store Website Order Share

- Total Period 2 orders: 887.
- Dark Store Website orders: 168 (18.9%).
- Other orders: 719 (81.1%).
- Dark Store Website orders represent a smaller share of total orders but have a significantly higher cancellation rate.
- Business observation: Management should prioritise investigating Dark Store Website cancellations to identify possible operational or technical issues, improve order fulfilment, and increase productivity.
- Further investigation is required before identifying the actual cause of cancellations.


### Extra Fact 4: Dark Store Website Cancellation Value

- Dark Store Website cancelled orders in Period 2: 80.
- Cancellation value from these orders: ₹67,504.
- Total cancellation value across all orders: ₹99,236.
- Dark Store Website cancellations account for approximately 68.0% of the total cancellation value.
- Business observation: Although Dark Store Website orders represent only 18.9% of total Period 2 orders, they contribute 68.0% of the cancellation value.
- Management should prioritise investigating this order group to reduce financial losses.


### Extra Fact 5: Opening Dates of Low-Volume Stores

- Guntur Brodipet opened on 26 October 2026.
- Warangal Hanamkonda opened on 20 November 2026.
- Both stores started operations during Period 2.
- Their shorter operating duration may partly explain their low order volumes.
- These stores do not meet the minimum 20-orders-per-period reliability requirement.
- Business observation: Management should consider store opening dates and operating duration before evaluating cancellation performance. These stores should not be ranked against established stores using the available data.

### Extra Fact 6: Average Ratings for Delivered Orders

- Period 1 average rating: 3.72.
- Period 2 average rating: 3.77.
- Average ratings increased slightly by 0.05 points.
- Business observation: Customer ratings for delivered orders showed a small improvement between the two periods.
- This does not prove a significant improvement in overall customer satisfaction or identify customer preferences for specific products.
- Further product-level and customer feedback analysis is required to understand customer preferences.


### Extra Fact 7: Cancelled Orders Without Delivery Dates

- Total cancelled orders: 162.
- Cancelled orders with a recorded delivery date: 0.
- All cancelled orders have a blank delivery date.
- Business observation: The delivery-date records are consistent with the cancelled order status, as no cancelled order has a recorded delivery date.
- This check supports the consistency of this particular field but does not guarantee that the entire database is error-free.

## Final Reconciliation

The SQL analysis was reconciled against the cleaned dataset.

| Reconciliation check | Expected value | SQL result | Difference |
|---|---:|---:|---:|
| Total orders | 1,587 | 1,587 | 0 |
| Delivered orders | 1,425 | 1,425 | 0 |
| Cancelled orders | 162 | 162 | 0 |
| Period 1 orders | 700 | 700 | 0 |
| Period 2 orders | 887 | 887 | 0 |
| Delivered revenue | ₹1,249,809 | ₹1,249,809 | ₹0 |
| Cancelled value | ₹133,486 | ₹133,486 | ₹0 |

**Conclusion:** All major reconciliation checks match. No differences were found between the cleaned dataset and SQL analysis for these checks.

**Additional information – Warangal Hanamkonda:**

- Period 1: 0 orders.
- Period 2: 0 orders.
- Total orders during the available data period: 0.
- Cancellation rate: Not applicable because no orders were recorded.
- The store opened on 20 November 2026 and had no recorded orders through 30 November 2026.