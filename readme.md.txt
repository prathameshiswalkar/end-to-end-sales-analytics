End-to-End Sales and Product Performance Analytics

Project Overview
This project presents a complete end-to-end sales analytics solution designed to evaluate revenue, profitability, product performance, and loss-making patterns. The primary objective is to enable data-driven decision-making by identifying growth opportunities, margin leakages, and seasonal trends through a structured and industry-aligned analytics workflow.

Tech Stack
Excel was used for initial data inspection and validation.
MySQL was used for data cleaning, transformation, and creation of analytical views.
Python (Pandas) was used for exploratory data analysis and feature engineering.
Power BI was used for building interactive dashboards and presenting business insights.

Project Execution Path
The project was executed in a sequential, tool-specific manner to reflect real-world analytics practices.

Step 1: Excel – Data Understanding and Validation
The raw sales dataset was inspected to understand column definitions, data types, and business meaning. A data dictionary was created, and data quality issues such as incorrect formats and inconsistencies were identified. Light cleaning tasks such as date formatting and text standardization were performed to prepare the data for database ingestion.

Folder: excel

Step 2: MySQL – Data Cleaning and Modeling
The cleaned dataset was imported into MySQL as a raw table. Data types for key columns such as dates, sales, profit, and quantity were enforced. Invalid values, including negative sales and incorrect quantities, were handled logically. Derived time attributes such as year and month were created, and analytical SQL views were built to support downstream analysis.

Folder: sql

Step 3: Python (Pandas) – Exploratory Data Analysis
Python was connected directly to the cleaned MySQL tables. The SQL cleaning logic was validated, followed by detailed exploratory data analysis covering sales trends, profitability, product performance, and time-based patterns. Business-oriented features such as profit margin and loss-order indicators were engineered, and clean datasets were generated for visualization.

Folder: python

Step 4: Power BI – Dashboards and Business Storytelling
An interactive Power BI report was developed using datasets generated through Python. Executive-level dashboards were designed to highlight key performance indicators, trends, product insights, and risk areas. The dashboards focus on answering core business questions related to performance, profitability, and seasonality.

Folder: powerbi

Data Pipeline
Raw CSV data was first inspected and validated in Excel. The data was then cleaned and modeled in MySQL, followed by exploratory analysis and feature engineering in Python. Finally, Power BI was used to visualize insights and support business decision-making.

Key Insights
A small percentage of orders contribute disproportionately to overall revenue while also driving a significant share of losses.
Several high-selling products consistently exhibit low or negative profit margins.
Sales demonstrate clear seasonal patterns with identifiable peak and low-performing periods.

Power BI Dashboards
The Executive Summary dashboard provides a high-level view of revenue, profit, margins, and loss-making orders.
The Product Performance dashboard evaluates sales, profit, and margin behavior across products.
The Time and Seasonality dashboard highlights monthly trends and seasonal variations.

Business Recommendations
Pricing and discount strategies should be reviewed for products generating consistent losses.
Greater focus should be placed on high-margin products to improve overall profitability.
Loss-making orders should be monitored as a core operational performance indicator.

Repository Structure
The data/raw directory contains the original dataset.
The data/cleaned directory contains processed datasets used for analysis and visualization.
The excel directory contains initial inspection and validation files.
The sql directory contains SQL cleaning scripts and analytical views.
The python directory contains exploratory analysis and feature engineering notebooks.
The powerbi directory contains the final dashboard file.
The images directory contains dashboard screenshots.

Future Enhancements
Future improvements may include sales forecasting using time-series techniques, automation of the data refresh pipeline, and customer-level profitability and segmentation analysis.

Conclusion
This project demonstrates a complete analytics lifecycle from raw data to business insights using industry-standard tools and methodologies. It reflects practical analyst workflows with an emphasis on structure, scalability, and business relevance.
