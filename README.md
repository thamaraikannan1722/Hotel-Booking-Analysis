# 🏨 Hotel Booking Funnel & Cancellation Analysis

## 📌 Project Overview

This project focuses on analysing hotel booking data to understand booking patterns, customer behaviour, distribution channels, monthly trends and cancellation rates.

The main objective is to generate meaningful business insights that help hotel management make better decisions regarding pricing, staffing, room availability and customer retention.

## 🎯 Project Objectives

- 📊 Analyse total hotel bookings.
- ❌ Identify booking cancellation patterns.
- 🏢 Analyse bookings by distribution channel.
- 📅 Understand monthly and seasonal booking trends.
- 👥 Identify valuable customer types.
- 💰 Analyse estimated revenue.
- 📈 Build an interactive Power BI dashboard.

## 📂 Dataset Information

- **Source:** Kaggle – Hotel Booking Demand Dataset
- **Total Records:** Approximately 119,390 rows
- **Total Columns:** 32

### Important Columns
- Hotel
- Is_Canceled
- Lead_Time
- Arrival_Date_Month
- Arrival_Date_Year
- Distribution_Channel
- Customer_Type
- ADR
- Stays_In_Weekend_Nights
- Stays_In_Week_Nights

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| 🟢 Excel | Data validation and preparation |
| 🗄️ SQL Server | Data storage and SQL analysis |
| 📊 Power BI | Dashboard creation and visualisation |
| ⚡ DAX | KPI calculations and measures |

## 🔄 Project Workflow

1. 📥 Downloaded the dataset from Kaggle.
2. 🧹 Performed data validation and preparation using Excel.
3. 🗄️ Imported the dataset into SQL Server.
4. 🔍 Performed data analysis using SQL queries.
5. 📊 Connected the data to Power BI.
6. 📈 Created KPI cards, charts and interactive dashboards.
7. 💡 Identified business insights and recommendations.

## 🔍 SQL Analysis – Four Business Questions

### 1️⃣ Booking Channel Analysis
**Business Question:** Which distribution channels generate the highest number of bookings and cancellations?

- Analysed bookings by distribution channel.
- Calculated total bookings.
- Identified cancelled bookings.
- Compared channel performance.

### 2️⃣ Lead Time Analysis
**Business Question:** How does the number of days between booking and arrival affect cancellations?

Created lead-time groups:
- 0–7 Days
- 8–30 Days
- 31–90 Days
- Above 90 Days

Calculated cancellation rates for each group.

### 3️⃣ Monthly Booking Trends
**Business Question:** Which months have the highest and lowest booking volumes?

- Analysed monthly booking trends.
- Calculated total bookings by month.
- Identified monthly cancellation rates.
- Identified high-demand and low-demand months.

### 4️⃣ Customer Type Analysis
**Business Question:** Which customer types are most valuable to the hotel?

- Analysed bookings by customer type.
- Calculated cancelled bookings.
- Estimated revenue.
- Compared average ADR.

## 📊 Power BI Dashboard

![HOTEL BOOKING DASHBOARD](https://github.com/thamaraikannan1722/Hotel-Booking-Analysis/blob/76e7dbf3bd939fcc8169a658bb081420c43ebe12/POWER%20BI/HOTEL%20OVERVIEW.png)
![Cancellation Dashboard](https://github.com/thamaraikannan1722/Hotel-Booking-Analysis/blob/c64663a0706dfc3d252b29c70f080a9687a713e5/POWER%20BI/Hotel%20bookings%20(2).png)

Created a two-page interactive report.

### 📄 Page 1 – Hotel Booking Performance Overview

**KPI Cards:**
- Total Bookings
- Cancelled Bookings
- Not Cancelled Bookings
- Cancellation Rate
- Average Lead Time
- Average ADR

**Visualisations:**
- 📊 Bookings by Distribution Channel
- 👥 Bookings by Customer Type
- 🍩 Bookings by Hotel Type
- 📈 Monthly Booking Trends

**Interactive Filters:**
- Booking Year
- Hotel Type
- Month

### 📄 Page 2 – Cancellation Deep Dive

**Visualisations:**
- Cancellation Rate by Lead Time Group
- Cancellation Rate by Hotel Type
- Cancellation Rate by Customer Type

This page focuses on understanding cancellation patterns across different booking categories.

## 💡 Key Business Insights

- 📅 Bookings made more than 90 days in advance had approximately 50.6% cancellation rate.
- 📅 Bookings made 0–7 days in advance had approximately 9.6% cancellation rate.
- 🏨 August recorded the highest booking volume, with 13,877 bookings.
- ❌ June recorded the highest monthly cancellation rate, approximately 41.46%.
- 👥 Transient customers contributed the highest booking volume, with 89,613 bookings.
- 💰 Transient customers also generated the highest estimated revenue.

## 🏢 Business Benefits

This analysis helps hotel management to:

- Identify high-performing booking channels.
- Understand customer booking behaviour.
- Monitor cancellation patterns.
- Identify peak and low-demand periods.
- Improve room availability planning.
- Develop suitable pricing strategies.
- Improve customer retention.

## ⚠️ Project Limitations

- The dataset contains reservation records, not website clickstream information.
- It does not track website steps such as search, room viewing or payment.
- Estimated revenue is based on ADR and stay duration, not actual payments collected.
- The analysis identifies patterns but does not prove why customers cancelled.

## 🏁 Conclusion

The Hotel Booking Funnel & Cancellation Analysis project demonstrates how Excel, SQL Server and Power BI can be used to transform raw hotel booking data into meaningful business insights.

The interactive dashboard helps hotel management understand booking performance, customer behaviour and cancellation trends, supporting better business decisions.

---

### 👨‍💻 Project Details

**Project Name:** Hotel Booking Funnel & Cancellation Analysis

**Dataset Source:** Kaggle – Hotel Booking Demand

**Tools Used:** Excel | SQL Server | Power BI | DAX

**Domain:** Hospitality & Business Analytics
