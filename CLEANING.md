# BigBasket Cancellation Analysis - Data Cleaning Log
## 1.purpose
This document records the data cleanig process applied to the BigBasket orders dataset.

The objective was to identify and correct data quality issues, seperate invalid records for quarantine, and prepare a reliable dataset for cancellation analysis.
The final cleaned dataset is named 'Valid_Orders'.

## 2. Data Quality Issue Log

The raw BigBasket dataset was examined using Power Query to identify data quality issues. The following issues were identified and handled:

| Issue | Column | Count | Action Taken |
|---|---|---:|---|
| Duplicate records | order_id | 21 extra rows | Removed duplicate rows, retaining one record per order ID. |
| Final null values | order_value | 6 | Moved records to Quarantine. |
| Negative values | order_value | 5 | Moved records to Quarantine_Negative. |
| High values (above ₹1,00,000) | order_value | 2 | Moved records to Quarantine_High_Value. |
| Invalid ratings (0) | rating | 5 | Replaced with null. |
| Invalid ratings (6) | rating | 4 | Replaced with null. |
| City spelling variations | city | Multiple variations | Standardized city names into four consistent values. |
| Status spelling variation | status | Spelling variation identified | Replaced `canceled` with `cancelled`. |

### Missing Values Retained in the Clean Dataset

Some missing values were valid exceptions and were retained:

| Column | Missing values | Treatment |
|---|---:|---|
| customer_id | 54 | Retained because these represent unregistered buyers. |
| delivery_date | 162 | Retained because cancelled orders do not have delivery dates. |
| rating | 563 | Retained as null because ratings were unavailable. |

Invalid ratings were also converted to null, as explained above.

3.Row Count Reconciliation
The raw dataset initially contained 1,621 rows.

During data cleaning:
.21 extra duplicate rows were removed.
.6 records with missing order value were quarantined.
.5 records with negative order values were quarantined.
.2 records with above ₹1,00,000 were quarantined.
After completing these steps,the final valid_orders dataset contain 1,587 rows.
Reconciliation:
1,621 - 21 - 6 - 5 - 2 = 1,587
"Validation confirmed that the final dataset contains 1,587 valid orders.
Invalid order values and duplicate order IDs are removed or quarantined.
Expected missing values were retained."


| Validation Check | Final Result |
|---|---:|
| Final valid orders | 1,587 |
| Duplicate order IDs | 0 |
| Missing order values | 0 |
| Negative order values | 0 |
| Order values above ₹1,00,000 | 0 |
| Invalid ratings (0 or 6) | 0 |
| Missing customer IDs | 54 |
| Missing delivery dates | 162 |
| Missing ratings | 563 |

**Conclusion:** The final dataset passed the validation checks. 
Expected missing values were retained because they represent unregistered customers,
 cancelled orders without delivery dates, and unavailable ratings.

## 5. Control Totals and Summary Statistics

### 5.1 Order Status Summary

| Metric | Count |
|---|---:|
| Total Orders | 1,587 |
| Delivered Orders | 1,425 |
| Cancelled Orders | 162 |

### 5.2 Order Value Summary

| Metric | Amount |
|---|---:|
| Total Order Value | ₹13,83,295 |
| Delivered Order Value | ₹12,49,809 |
| Cancelled Order Value | ₹1,33,486 |
| Average Order Value | ₹871.60 |
| Median Order Value | ₹596 |
| Standard Deviation | ₹1,448.48 |
| Minimum Order Value | ₹180 |
| Maximum Order Value | ₹52,400 |

### 5.3 Reconciliation

Delivered orders + Cancelled orders = Total orders.

1,425 + 162 = 1,587

Delivered order value + Cancelled order value = Total order value.

₹12,49,809 + ₹1,33,486 = ₹13,83,295.

**Conclusion:** The order counts and order values reconcile correctly with the final clean dataset.

## 6. Cleaning Rules and Transformations

| Column / Issue | Cleaning Action | Purpose |
|---|---|---|
| order_id | Removed duplicate order IDs, keeping one record per order ID. | Ensure each order is counted once. |
| order_value | Removed ₹ symbol and commas, trimmed spaces, and converted values to whole numbers. | Enable numerical analysis. |
| order_value | Quarantined blank, negative, and above ₹1,00,000 values. | Exclude invalid order values. |
| city | Trimmed spaces and standardized city names. | Maintain consistent city groups. |
| status | Trimmed spaces, standardized text, and changed `canceled` to `cancelled`. | Maintain consistent order statuses. |
| order_date | Converted text dates into Date format using English (United Kingdom) locale. | Interpret DD/MM/YYYY dates correctly. |
| delivery_date | Converted text dates into Date format using English (United Kingdom) locale. | Ensure consistent date formatting. |
| rating | Converted to whole numbers and replaced values outside 1–5 with null. | Keep only valid ratings. |

### 6.1 City Name Mapping

| Original Value | Standardized Value |
|---|---|
| Hyd | Hyderabad |
| Hyderbad | Hyderabad |
| Vizag | Visakhapatnam |

### 6.2 Missing Values Retained

- `customer_id`: 54 blanks retained because they represent unregistered buyers.
- `delivery_date`: 162 blanks retained because these orders were cancelled.
- rating: 563 final null values, including unavailable ratings and 9 invalid ratings (5 zeros and 4 sixes) converted to null.

**Conclusion:** Cleaning transformations were applied in Power Query to prepare a consistent dataset for further analysis.

## 7. City-wise Order Status Analysis

A PivotTable was created in Excel using the cleaned `Valid_Orders` dataset.

**PivotTable Configuration:**
- Rows: City
- Columns: Status
- Values: Count of order_id

**Purpose:**
To compare delivered and cancelled orders across different cities.

**Control Check:**
- Total Orders: 1,587
- Delivered Orders: 1,425
- Cancelled Orders: 162
- Grand Total: 1,587

**Conclusion:** The PivotTable provides a city-wise view of order status and helps identify differences in cancellation patterns across cities.

### 7.1 City-wise Order Status Results

| City | Delivered | Cancelled | Total Orders |
|---|---:|---:|---:|
| Guntur | 3 | 3 | 6 |
| Hyderabad | 575 | 68 | 643 |
| Vijayawada | 346 | 41 | 387 |
| Visakhapatnam | 501 | 50 | 551 |
| **Grand Total** | **1,425** | **162** | **1,587** |

**Conclusion:** Hyderabad recorded the highest order volume, with 643 orders. Guntur had only 6 orders. The city-wise totals reconcile with the overall cleaned dataset.

## 8. Quarantine Summary

Invalid order records were separated from the final clean dataset instead of being silently deleted.

| Query / Category | Issue | Records |
|---|---|---:|
| Quarantine | Missing order_value | 6 |
| Quarantine_Negative | Negative order_value | 5 |
| Quarantine_High_Value | order_value above ₹1,00,000 | 2 |

**Total quarantined records: 13**

These records were excluded from the final Valid_Orders dataset.

The 21 duplicate extra rows were handled separately by keeping one record per order_id.

## 9. Before-and-After Validation

| Validation check | Raw data (1,621 rows) | Clean data (1,587 rows) |
|---|---:|---:|
| Total rows (COUNT) | 1,621 | 1,587 |
| Non-empty order IDs (COUNTA) | 1,621 | 1,587 |
| Duplicate extra rows | 21 | 0 |
| Blank order values | 6 | 0 |
| Negative order values | 5 | 0 |
| Order values above ₹1,00,000 | 2 | 0 |
| Invalid ratings (0 or 6) | 9 | 0 |

**Conclusion:** The final dataset contains 1,587 valid orders. Duplicate records and invalid order values were handled, and invalid ratings were converted to null.
