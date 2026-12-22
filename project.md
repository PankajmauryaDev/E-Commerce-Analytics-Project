# 🛒 E-Commerce Data Analytics Project

An end-to-end E-Commerce Data Analytics project using **MySQL, Python, and Power BI** to explore sales performance, customer behavior, product trends, order patterns, and business insights.

This project uses the Brazilian E-Commerce Public Dataset by Olist.

> 🚧 **Project Status: In Progress**
>
> This repository is being developed step by step. The README will be updated as new analysis, visualizations, and dashboards are completed.

---

## 📌 Project Overview

The objective of this project is to analyze an e-commerce business using real-world transactional data and transform raw data into meaningful business insights.

The project follows an end-to-end analytics workflow:

1. Database connection and data loading.
2. Data exploration and quality checking using SQL.
3. Data cleaning and exploratory data analysis using Python.
4. Business analysis and KPI development.
5. Interactive dashboard development using Power BI.
6. Business insights and recommendations.

## 🗂️ Dataset Information

**Dataset:** Brazilian E-Commerce Public Dataset by Olist

The database contains the following 9 tables:

| Table Name | Description |
|---|---|
| olist_customers_dataset | Customer information |
| olist_geolocation_dataset | Geographic location data |
| olist_order_items_dataset | Products included in orders |
| olist_order_payments_dataset | Order payment information |
| olist_order_reviews_dataset | Customer reviews and ratings |
| olist_orders_dataset | Order details and delivery information |
| olist_products_dataset | Product information |
| olist_sellers_dataset | Seller information |
| product_category_name_translation | Product category translations |

**Database Name:** `sale_revenues`

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Database management and SQL analysis |
| Python | Data cleaning and exploratory data analysis |
| Pandas | Data manipulation |
| SQLAlchemy | Python-MySQL database connection |
| Power BI | Interactive dashboards and data visualization |
| Jupyter Notebook | Python development and analysis |
| Git & GitHub | Version control and project documentation |

## 📁 Project Structure

```text
E-Commerce-Analytics-Project/
│
├── data/
│   └── Dataset CSV files
│
├── DataBase_connection.ipynb
│
├── E-commerce-Analysis.sql
│
├── important.ipynb
│
└── README.md
```

*The folder structure will be updated as the project develops.*

## ✅ Project Progress

### Phase 1: Database Connection and Data Loading

- [x] Collected and organized dataset CSV files.
- [x] Created MySQL database `sale_revenues`.
- [x] Connected Python with MySQL using SQLAlchemy.
- [x] Loaded CSV files into MySQL tables using Pandas.

### Phase 2: SQL Data Exploration and Analysis

**Completed so far:**

- [x] Database and table exploration.
- [x] Column names and data type inspection.
- [x] Record count analysis for database tables.
- [x] Initial NULL value checks.
- [x] Order status distribution analysis.
- [x] Delivery timestamp validation.

**In Progress:**

- [ ] Primary key and foreign key identification.
- [ ] Duplicate record analysis.
- [ ] Referential integrity validation.
- [ ] Complete data quality assessment.
- [ ] Business-focused SQL analysis.
- [ ] Advanced SQL queries using JOINs, CTEs, subqueries, and window functions.

### Phase 3: Python Data Analysis

- [ ] Data extraction from MySQL.
- [ ] Data cleaning and preprocessing.
- [ ] Missing value treatment.
- [ ] Exploratory Data Analysis (EDA).
- [ ] Sales and revenue trend analysis.
- [ ] Customer and product analysis.
- [ ] Data visualization using Python.

### Phase 4: Power BI Dashboard

- [ ] Connect Power BI with the analyzed data.
- [ ] Data modeling and relationship management.
- [ ] Create DAX measures and calculated columns.
- [ ] Develop interactive dashboards.
- [ ] Sales performance analysis.
- [ ] Customer and product performance analysis.
- [ ] Delivery and payment analysis.

### Phase 5: Business Insights and Recommendations

- [ ] Identify key business trends.
- [ ] Analyze customer purchasing behavior.
- [ ] Identify top-performing products and categories.
- [ ] Evaluate delivery performance.
- [ ] Generate actionable business recommendations.

## ⚙️ Project Setup

### 1. Clone the Repository

```bash
git clone https://github.com/PankajmauryaDev/E-Commerce-Analytics-Project.git
```

### 2. Install Required Python Libraries

```bash
pip install pandas sqlalchemy pymysql jupyter
```

### 3. Create MySQL Database

```sql
CREATE DATABASE sale_revenues;
```

### 4. Configure Database Connection

Update the MySQL connection details in `DataBase_connection.ipynb` with your local database credentials.

**Note:** Keep database passwords private. Do not commit credentials to GitHub.

### 5. Load Dataset

Place the dataset CSV files inside the `data/` folder and execute the database connection notebook.

### 6. Run SQL Analysis

Open `E-commerce-Analysis.sql` in MySQL Workbench and execute the queries.

## 📊 Key Business Questions

The project aims to answer questions such as:

- What is the overall sales and revenue performance?
- Which product categories generate the highest revenue?
- Which states and cities contribute the most orders?
- What are the customer purchasing patterns?
- Which payment methods are most commonly used?
- How efficiently are orders delivered?
- What factors influence customer review scores?
- Who are the top-performing sellers?

*These are planned analytical questions, not completed findings.*

## 📈 Expected Deliverables

- SQL analysis scripts.
- Python data cleaning and EDA notebooks.
- Business insights and visualizations.
- Interactive Power BI dashboard.
- Final project documentation.

## 🔄 Project Updates

This README will be maintained throughout project development.

New sections, completed milestones, SQL analysis, Python visualizations, and Power BI dashboard screenshots will be added as the project progresses.

---

**Developed by:** Pankaj Maurya

**GitHub:** [PankajmauryaDev](https://github.com/PankajmauryaDev)

**Repository:** [E-Commerce Analytics Project](https://github.com/PankajmauryaDev/E-Commerce-Analytics-Project)

**Status:** 🚧 Currently in Development