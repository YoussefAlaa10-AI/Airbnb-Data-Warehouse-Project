# Airbnb Data Warehouse & Analytics Project

## 📌 Project Overview

This project demonstrates an end-to-end Data Warehouse solution built using the **Medallion Architecture (Bronze → Silver → Gold)** on an Airbnb dataset.

The objective is to transform raw Airbnb data into a business-ready analytical model, build a **Star Schema Data Warehouse**, and create an interactive **Power BI Dashboard** for business insights and decision-making.

---

## 🏗️ Architecture

### 🥉 Bronze Layer

Raw data ingestion layer.

Responsibilities:

- Load source Airbnb CSV files.
- Store data without modifications.
- Preserve original records for traceability.

Folder:

```text
1_bronze_layer/
```

---

### 🥈 Silver Layer

Data cleaning and transformation layer.

Responsibilities:

- Handle missing values.
- Remove duplicates.
- Correct data types.
- Perform feature engineering.
- Merge source datasets.
- Build the Master Dataset.

Folder:

```text
2_silver_layer/
```

---

### 🥇 Gold Layer

Business-ready analytical layer.

Responsibilities:

- Build a Star Schema.
- Create Fact and Dimension tables.
- Optimize data for reporting and analytics.

Folder:

```text
3_gold_layer/
```

---

## ⭐ Star Schema Design

### Fact Table

#### Fact_Listings

Contains business metrics such as:

- RealSum
- Price_Per_Person
- Cleanliness_Rating
- Guest_Satisfaction_Overall

Foreign Keys:

- CityKey
- RoomTypeKey
- PropertyKey
- LocationKey
- WeekTypeKey

---

### Dimension Tables

#### Dim_City

- City Name

#### Dim_RoomType

- Room Type

#### Dim_Property

- Bedrooms
- Person Capacity
- Host Is Superhost
- Premium Listing
- Business Listing

#### Dim_Location

- Distance from City Center
- Metro Distance
- Metro Accessibility
- Attraction Index
- Restaurant Index

#### Dim_WeekType

- Weekday / Weekend

---

## 📊 Power BI Dashboard

Folder:

```text
4_powerbi_dashboard/
```

### Dashboard Pages

#### 1. Executive Overview

- Market Summary
- Revenue Metrics
- Satisfaction Metrics
- Geographic Overview

#### 2. Pricing Intelligence

- Price Analysis
- Price Drivers
- Room Type Pricing
- Bedroom Pricing

#### 3. Location Intelligence

- City Analysis
- Distance Impact
- Metro Accessibility Impact
- Geographic Insights

#### 4. Guest Experience & Quality

- Guest Satisfaction Analysis
- Cleanliness Analysis
- Quality Insights

#### 5. Market Segmentation

- Room Type Distribution
- Bedroom Distribution
- Property Profiling
- Market Structure Analysis

---

## 🛠️ Tools & Technologies

### Data Processing

- Python
- Pandas
- NumPy

### Database

- SQL Server
- T-SQL

### Data Warehouse

- Star Schema
- Medallion Architecture

### Visualization

- Power BI

### Web Scraping

- Selenium

---

## 📂 Project Structure

```text
Airbnb-Data-Warehouse-Project/

│
├── 1_bronze_layer/
├── 2_silver_layer/
├── 3_gold_layer/
├── 4_powerbi_dashboard/
├── other_scripts/
│
├── README.md
└── requirements.txt
```

---

## 💡 Key Business Insights

- Analyze Airbnb pricing behavior across multiple cities.
- Identify factors affecting guest satisfaction.
- Understand the impact of location on property value.
- Segment the market by room type and property characteristics.
- Build a scalable analytical model using a Star Schema Data Warehouse.

---

## 🚀 How to Run the Project

### Bronze Layer

Load the raw Airbnb datasets into the Bronze layer.

### Silver Layer

Run cleaning, preprocessing, and feature engineering scripts to build the Master Dataset.

### Gold Layer

Execute SQL scripts to create Dimension and Fact tables and build the Star Schema.

### Power BI

Open the `.pbix` file and connect it to the Gold Layer tables for reporting and analysis.

---

## 👨‍💻 Author

### Youssef Alaa

- Data Analyst
- Data Scientist
- AI Engineer

GitHub:

https://github.com/YoussefAlaa10-AI
