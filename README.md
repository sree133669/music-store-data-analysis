# 🎵 Music Store Data Analytics

A complete **Music Store Data Analytics project** that combines **SQL, Python, Pandas, Matplotlib, MySQL, Power BI, and DAX** to transform raw music-store data into meaningful business insights and interactive dashboards.

---

## 📌 Project Overview

This project analyzes a music store database to understand **sales performance, customer behavior, music preferences, and revenue trends**.

The project starts with database exploration and SQL analysis and was extended with Python-based analysis and an interactive **Power BI dashboard**.

The goal is to answer practical business questions such as:

- 💰 How much revenue is the store generating?
- 👥 How many customers and orders does the store have?
- 🎵 Which genres generate the most revenue?
- 🎤 Which artists generate the highest revenue?
- 🎶 Which tracks perform the best?
- 🌍 Which countries contribute the most revenue?
- 👤 Which customers generate the most revenue?
- 📈 How does revenue change over time?

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| **MySQL** | Database management and querying |
| **SQL** | Data extraction, analysis and business questions |
| **Python** | Data analysis and exploration |
| **Pandas** | Data manipulation |
| **Matplotlib** | Data visualization |
| **Power BI** | Interactive business dashboard |
| **DAX** | Measures and KPI calculations |
| **Git & GitHub** | Version control and project sharing |



📊 Power BI Dashboard

The project includes a professional **two-page Power BI dashboard**.

Page 1 — Sales & Customer Analytics

The executive overview contains:

- 💰 Total Revenue
- 👥 Total Customers
- 🧾 Total Orders
- 🎵 Tracks Sold
- 📈 Revenue Trend Over Time
- 🎼 Revenue by Genre
- 🎤 Top 10 Artists by Revenue
- 🎶 Top 10 Tracks by Revenue

### Page 2 — Customer & Product Insights

The second page provides deeper analysis through:

- 📈 Revenue Trend Over Time
- 👤 Top 10 Customers by Revenue
- 🌍 Country filter
- 🎼 Genre filter
- 📅 Invoice Date filter

The dashboard allows users to interactively filter the data and explore different aspects of the store's performance.

---

## 📸 Dashboard Preview

### Sales & Customer Analytics

![Music Store Sales & Customer Analytics]

### Customer & Product Insights

![Music Store Customer & Product Analysis

---

## 🔍 Key Business Insights

The analysis focuses on identifying:

- Revenue-generating genres and artists
- Best-performing individual tracks
- Highest-value customers
- Revenue contribution across countries
- Customer and order volume
- Revenue trends over time
- Overall sales performance

These insights can help a music-store business understand **what sells, who buys, where revenue comes from, and which products or customers deserve greater attention**.

---

## 🧮 Power BI DAX Measures

The dashboard uses dedicated DAX measures instead of relying only on automatically generated aggregations.

Examples include:

**Total Revenue**

```DAX
Total Revenue =
SUMX(
    'music_store invoice_line',
    'music_store invoice_line'[quantity] *
    'music_store invoice_line'[unit_price]
)
```

**Total Orders**

```DAX
Total Orders =
DISTINCTCOUNT('music_store invoice'[invoice_id])
```

**Total Customers**

```DAX
Total Customers =
DISTINCTCOUNT('music_store customer'[customer_id])
```

**Tracks Sold**

```DAX
Tracks Sold =
SUM('music_store invoice_line'[quantity])
```

---

## 🗂️ Project Structure

```text
music-store-data-analysis/
│
├── Data analysis report/
│   └── Data analysis documentation
│
├── data/
│   └── Dataset files
│
├── images/
│   └── Dashboard screenshots and visualizations
│
├── python/
│   └── Python analysis notebooks/scripts
│
├── sql/
│   └── SQL queries and analysis
│
├── Music_Store_Analytics.pbix
│
└── README.md
```

---

## 💻 SQL Analysis

The SQL section contains queries used to explore and analyze the Music Store database.

Topics covered include:

- Customer analysis
- Sales analysis
- Revenue calculations
- Genre analysis
- Artist analysis
- Track analysis
- Country-level analysis
- Aggregations and grouping
- Joins
- Subqueries
- Business-oriented SQL questions

👉 **[View SQL Analysis](sql/)**

---

## 🐍 Python Analysis

Python was used for additional data exploration and visualization.

The analysis uses:

- Pandas
- Matplotlib
- Data cleaning
- Aggregation
- Exploratory data analysis
- Visualization

👉 **[View Python Analysis](python/)**

---

## 📊 Power BI Dashboard

The Power BI report contains an interactive dashboard and DAX measures used for the Business analysis.

👉 **[Open Power BI Dashboard File](Music Store data analysis.pbix)**

> To open the dashboard, download the `.pbix` file and open it using Power BI Desktop.

---

## 📁 Data

The `data` folder contains the datasets used for the project.

👉 **[View Project Data](data/)**

---

## 🎯 What This Project Demonstrates

This project demonstrates practical skills in:

- SQL database analysis
- Relational data understanding
- Data cleaning and preparation
- Exploratory data analysis
- Python data analysis
- Data visualization
- Power BI dashboard development
- DAX measure creation
- KPI development
- Business intelligence
- Turning raw data into actionable insights

---

## 🚀 How This Project Can Be Used

A business could use this type of analytics solution to:

1. Monitor revenue and sales performance.
2. Identify high-performing products and artists.
3. Understand customer purchasing behavior.
4. Compare revenue across countries.
5. Identify valuable customers.
6. Track changes in revenue over time.
7. Make data-driven decisions about products and customers.

---

## ⭐ Support the Project

If you found this project useful, interesting, or helpful:

### ⭐ Consider giving this repository a star!

It helps support the project and motivates me to build and share more data analytics projects. 🚀

---

## 👩‍💻 Author

**Sreenidi Ganda**

Built as a hands-on data analytics project combining **SQL + Python + Power BI** to demonstrate an end-to-end approach to data analysis and business intelligence.
