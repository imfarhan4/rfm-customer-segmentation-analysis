# Dataset Documentation

This folder contains information about the dataset used for the **RFM Customer Segmentation & Analysis** project.

## Dataset Information

| Attribute | Details |
|---|---|
| Dataset Name | Online Retail II |
| Source | UCI Machine Learning Repository |
| File Format | CSV |
| Data Type | Historical online retail transaction data |
| Time Period | December 2009 – December 2011 |

## Dataset Description

The Online Retail II dataset contains transactional records from a UK-based online retail business. It includes information about customer purchases, products, invoice details, quantities, prices, and transaction dates.

The dataset is used to analyse customer purchasing behaviour and perform RFM (Recency, Frequency, Monetary) segmentation.

## Key Columns

| Column | Description |
|---|---|
| Invoice | Unique invoice number |
| StockCode | Product identifier |
| Description | Product description |
| Quantity | Quantity of products purchased |
| InvoiceDate | Date and time of transaction |
| Price | Unit price of the product |
| Customer ID | Unique customer identifier |
| Country | Customer's country |

## Data Usage

The dataset is used for:

- Customer purchasing behaviour analysis.
- Transaction exploration and data preparation using SQL.
- Data cleaning and RFM calculations using Python.
- Customer segmentation based on Recency, Frequency and Monetary values.
- Business analysis and interactive reporting using Power BI.


## Note

The dataset contains historical transaction records. The project uses **10 December 2011** as the RFM snapshot date for customer segmentation.
