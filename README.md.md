# 📊 Amazon Sales Analytics Dashboard

**End-to-End Data Analytics Portfolio Project | Python • MySQL • Power BI**

An interactive Amazon sales-report analysis project that combines Python data cleaning and exploratory analysis, MySQL business queries, and a Power BI dashboard with KPI cards, filters, and dynamic insights.

> **Portfolio disclaimer:** This is an independent educational analysis, not an official Amazon report. The figures come from the selected dataset, and non-cancelled order amounts are not verified collected revenue.

## 🔗 Project Links

- 🐍 [Python Jupyter Notebook](Amazon_Sales_Analysis.ipynb)
- 🗄️ [MySQL Analysis](Amazon_Sales_SQL.sql)
- 📊 [Power BI Dashboard](Amazon_Sales_Analytics_Dashboard.pbix)
- 🖼️ [Dashboard Screenshot](Dashboard_Screenshot.png)
- 📥 [Dataset on Kaggle](https://www.kaggle.com/datasets/rohitmangla2004/amazon-sales)
- 🌐 **GitHub Repository:** `https://github.com/YOUR_USERNAME/Amazon-Sales-Analytics` *(replace with your actual URL)*

The local file links work once the files are uploaded with these names. Do not publish the repository URL placeholder as a real link.

## 🎯 Project Objectives

- Analyze monthly sales amount trends and product categories.
- Identify top SKUs by non-cancelled quantity.
- Compare sales amounts across shipping states.
- Examine order statuses and cancellation rate.
- Build an interactive dashboard with business insights that update with slicers.

## 🛠️ Tech Stack

| Technology | Purpose |
| --- | --- |
| Python, Pandas, NumPy | Data cleaning and exploration |
| Matplotlib, Seaborn | EDA visualizations |
| MySQL | Aggregations, CTEs, `DENSE_RANK()` and reporting queries |
| Power BI, DAX | Interactive dashboard, KPIs, slicers and dynamic insights |

## 🧹 Data Preparation

1. Loaded `Amazon Sale Report.csv` into Jupyter Notebook.
2. Inspected missing values and duplicate rows.
3. Removed unnecessary index and unnamed columns.
4. Replaced selected missing categorical values with explicit placeholders.
5. Kept missing monetary amounts as missing rather than assigning zero.
6. Converted dates and exported `Amazon_Cleaned_Data.csv`.

## 🔍 Python & SQL Analysis

- Category-wise recorded sales amount
- Monthly recorded sales trend
- Top 10 SKUs by quantity
- Top 10 shipping states by recorded amount
- Order status distribution and cancellation rate
- SQL CTEs, aggregations and window-function rankings

## 📈 Power BI Dashboard Features

### KPI Cards
- 🛒 Total Orders (distinct Order IDs)
- 💰 Total Sales Amount (excluding cancelled records)
- 📦 Total Quantity Sold (excluding cancelled records)
- ❌ Cancellation Rate (order-record basis)

### Visualizations
- Monthly Sales Trend: line chart
- Order Status Analysis: donut chart
- Category-wise Sales: horizontal bar chart
- Top 10 Selling Products: column chart
- Top 10 States by Sales: horizontal bar chart
- Dynamic Key Business Insights card

### Interactive Slicers
1. Date Range
2. Category
3. State
4. Fulfilment
5. Sales Channel

### Dashboard Design
Dark navy background, orange and blue accents, transparent chart backgrounds, colored KPI icons, and a custom Amazon-inspired layout.

## 🖼️ Dashboard Preview

![Amazon Sales Analytics Dashboard](Dashboard_Screenshot.png)

*Add your actual Power BI screenshot to the repository using this filename.*

## 📁 Repository Structure

```text
Amazon-Sales-Analytics/
├── README.md
├── Amazon_Sales_Analysis.ipynb
├── Amazon_Sales_SQL.sql
├── Amazon_Sales_Analytics_Dashboard.pbix
└── Dashboard_Screenshot.png
```

## ▶️ How to Reproduce

1. Download the dataset from the Kaggle link and check its terms of use.
2. Place `Amazon Sale Report.csv` alongside the Jupyter notebook.
3. Run notebook cells in order; export `Amazon_Cleaned_Data.csv`.
4. Import the cleaned CSV into MySQL and execute the SQL queries, checking column names and types.
5. Open the `.pbix` file in Power BI Desktop, update the CSV data source path, and refresh.
6. Test each slicer and compare KPIs with Python and SQL outputs.

## 💡 Key Business Insights

**Fill in these fields with the actual results shown by your Power BI measures before publishing:**

- **Top Category:** `[Category]`
- **Top Performing State:** `[State]`
- **Best Sales Month:** `[YYYY-MM]`
- **Top Selling SKU:** `[SKU]`
- **Cancellation Rate:** `[Rate]%`

These values should update with the dashboard filters. The highest category or state does not establish the cause of its performance.

## ⚠️ Data Limitations

- Recorded non-cancelled sales amount is a proxy, not confirmed realized revenue.
- No reliable cost data to calculate actual profit or margin.
- No stable customer ID to support customer-level RFM or lifetime value analysis.
- Order-record counts are not necessarily distinct-order counts.
- Confirm date format, currency and dataset permissions before publishing.

## 💼 Resume Description

**Amazon Sales Analytics | Python, MySQL, Power BI**

- Cleaned and analyzed sales-report data using Python and Pandas.
- Wrote SQL aggregations, CTEs and window functions to analyze sales patterns and rank products.
- Developed an interactive Power BI dashboard with DAX measures, KPI cards, five slicers and dynamic business insights.
- Visualized monthly trends, category performance, SKU quantities, regional distribution and cancellations.

## 📌 Disclaimer

Independent portfolio project for learning and demonstration. Not affiliated with or endorsed by Amazon.
