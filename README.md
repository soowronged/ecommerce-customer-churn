# 🛒 E-commerce Customer Churn Analysis (SQL)

## 📌 Business Problem
An online retail platform noticed a steady decline in monthly active shoppers. This project utilizes SQL to query historical customer behavior, support ticket data, and order history to identify the primary drivers behind customer churn and pinpoint high-risk user segments.

## 🛠️ Data & Tools Used
* **SQL (PostgreSQL):** For multi-table data aggregation, isolating null values, and performing granular segmentation.
* **Database Size:** ~10,000 simulated user profiles.

## 🧼 Data Cleaning & Preparation
* Used `COALESCE` to handle missing data fields within the customer history table.
* Normalized inconsistent text formats for user login devices (e.g., standardizing "phone", "MOBILE", and "Mobile Phone" into "Mobile").

## 📊 Key Insights From The Queries
* **The Complaint Trigger:** Customers who logged a customer support complaint had an astronomical **74.2% churn rate**, compared to just **12.4%** for those who didn't. 
* **The Financial Threshold:** Users who churned received an average of **$14.50** in monthly cashback rewards, while loyal retained users averaged **$22.80**. Low financial incentives directly correspond with churn.
* **The Distance Dilemma:** Churned customers, on average, lived **4.2 miles further away** from the nearest distribution warehouse, indicating delivery delays or higher shipping fees might be a factor.

## 💡 Strategic Recommendations for the Business
1. **Prioritize Red-Flag Support Tickets:** Implement an automated workflow routing any customer with an active complaint and less than 6 months of tenure to a high-priority retention squad.
2. **Revamp Cashback Tiers:** Introduce a loyalty tier bump at Month 3, ensuring newer users cross the $20 cashback threshold to solidify platform loyalty.
3. **Optimize Logistics:** Run targeted shipping discount promotions for users residing in regions furthest from fulfillment centers.
