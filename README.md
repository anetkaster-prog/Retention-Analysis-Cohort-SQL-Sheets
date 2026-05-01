# User Retention & Cohort Analysis (SQL + Google Sheets)

## 📌 Project Overview
This project focuses on analyzing user retention and performing cohort analysis to understand customer behavior and lifecycle. The goal was to identify how well the product retains users over time and pinpoint stages where churn occurs.

## 🛠 Tech Stack
* **SQL (DBeaver)**: Used for data extraction, cleaning, and complex aggregations of raw event data.
* **Google Sheets**: Used for building the final cohort matrix (heat map) and calculating retention metrics.

## 📊 Project Deliverables
You can view the full interactive analysis and calculations here:
👉 [**https://docs.google.com/spreadsheets/d/1tHM1k9WZWYi7p2dEA1cdDscADuZFkgoOCASxn5Pli3w/edit?usp=sharing**]

### Key Insights:
* **Organic vs. Promo:** Organic users demonstrate significantly higher loyalty, with an 11% retention rate after 5 months, compared to only 1% for promo-acquired users.
* **Critical Drop-off:** The first month after acquisition is the most critical period, with churn reaching 55% for promo users and 30% for organic ones.
* **Top Performer:** The "Organic 2025-03-01" cohort showed an exceptional 92% retention rate in its second month, far exceeding the average.
* **Anomaly Detected:** The "All Users" cohort from 2025-03-01 showed a rare 2% retention increase (from 72% to 74%) between months 1 and 2, indicating successful re-engagement efforts.
* **Strategic Recommendation:** Focus marketing budget on organic growth (SEO, Content) for long-term LTV, while improving the onboarding experience for promo users to reduce the initial 55% churn.

## 📁 Repository Structure
* `query.sql` — Full SQL script used for data preparation and aggregation.

## 📈 Visual Results
*<img width="783" height="550" alt="Знімок екрана 2026-05-01 183633" src="https://github.com/user-attachments/assets/1b6ebcb3-d43a-4d3f-a07c-ef474b557bdf" />
