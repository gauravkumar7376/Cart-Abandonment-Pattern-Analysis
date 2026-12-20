# Cart Abandonment & Purchase Funnel Analysis

An end-to-end data analytics project focused on analyzing customer shopping behaviour, identifying purchase funnel drop-offs, and finding opportunities to improve e-commerce conversions.

## 1. Tools & Technologies

| Tool | Purpose |
|---|---|
| SQL Server | Data analysis and business queries |
| Python (Pandas, NumPy) | Data cleaning and EDA |
| Power BI & DAX | Interactive dashboard and visualization |
| Matplotlib & Seaborn | Exploratory data visualization |
| Gamma | Project presentation |

## 2. Project Overview

The goal of this project is to understand where customers drop off during their shopping journey, identify factors contributing to cart abandonment, and provide actionable business recommendations to improve conversions.

## 3. Project Workflow

**1. Data Cleaning & EDA – Python**
- Explored and cleaned the e-commerce dataset.
- Handled missing values, duplicates, and invalid prices.
- Performed stratified sampling to create a representative 20,000-row dataset.
- Created features such as Price Segment, User Segment, and Time of Day.

**2. Business Analysis – SQL**
- Analyzed the View → Cart → Purchase funnel.
- Identified major drop-off points and cart abandoners.
- Analyzed revenue, top products, and customer segments.
- Used CTEs, aggregations, and Window Functions.

**3. Dashboard Development – Power BI**
- Built an interactive purchase funnel dashboard.
- Created KPIs for sessions, purchases, conversion, and cart abandonment.
- Analyzed category-wise drop-offs, customer segments, and shopping trends.
- Used DAX measures and interactive filters.

**4. Reporting & Presentation**
- Documented key findings and business insights.
- Created a project presentation using Gamma.

## 4. Dataset

- **Original Records:** 42.44 Million
- **Cleaned Records:** 41.59 Million
- **Final Sample:** 20,000 rows
- **Original Dataset:** 2019-Oct.csv
- **Columns:** 9

## 5. Dashboard Preview

The Power BI dashboard highlights customer purchase behaviour, conversion rates, and major drop-off points across the shopping journey.

<img width="1325" height="712" alt="image" src="https://github.com/user-attachments/assets/e30d61bf-e60f-4607-9fb5-8595fc68c3bb" />


**Key Metrics**

| Metric | Value |
|---|---:|
| Total Sessions | 20K |
| Product Views | 12K |
| Purchases | 3K |
| Conversion Rate | 25.0% |
| Cart Abandonment Rate | 31.11% |

## 6. Key Business Insights

- **Checkout Drop-off:** 65.5% of customer drop-offs happen during checkout.
- **Category:** Appliances have the highest drop-off rate at 32.10%.
- **Customer Segment:** Regular users account for 56% of traffic.
- **Peak Activity:** Evenings are the busiest shopping periods, especially Tuesday to Thursday.

## 7. Business Recommendations

- Simplify checkout and introduce guest checkout.
- Improve appliance product information with delivery dates, warranties, and EMI options.
- Schedule promotions and cart reminders during peak shopping hours.
- Introduce loyalty rewards to improve customer retention.
- Use product bundles and free-shipping offers to increase order value.

## 8. How to Run

1. Clone or download the repository.
2. Install the required Python libraries: `pandas`, `numpy`, `matplotlib`, and `seaborn`.
3. Run the Jupyter Notebook for data cleaning and EDA.
4. Import the cleaned CSV into SQL Server and execute the SQL queries.
5. Open the Power BI `.pbix` file in Power BI Desktop.
6. Explore the dashboard and review the project report.

---

**Key Skills:** SQL | Python | Pandas | EDA | Data Cleaning | Power BI | DAX | Business Analysis
