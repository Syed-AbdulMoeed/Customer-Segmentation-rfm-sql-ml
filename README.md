# 📊 Customer Segmentation using RFM Analysis (SQL + Machine Learning)

## 📌 Overview

This project builds an end-to-end customer segmentation pipeline using the Online Retail dataset.
The goal is to identify meaningful customer groups based on purchasing behavior and derive insights for customer retention and targeting.

The workflow covers:

* Data cleaning and normalization using SQL
* Feature engineering using RFM (Recency, Frequency, Monetary)
* Unsupervised learning (K-Means clustering)
* Business interpretation of customer segments

---

## 🗂️ Dataset

This project uses the **Online Retail dataset** from the
UCI Machine Learning Repository

🔗 [https://archive-beta.ics.uci.edu/dataset/352/online+retail](https://archive-beta.ics.uci.edu/dataset/352/online+retail)

---

## ⚙️ Tech Stack

* **SQL (PostgreSQL)** – data cleaning, normalization, aggregation
* **Python (pandas, NumPy)** – data processing
* **scikit-learn** – clustering (K-Means, scaling)
* **matplotlib / seaborn** – visualization

---

## 🏗️ Project Pipeline

### 1. Data Engineering (SQL)

* Loaded raw CSV into a staging table
* Cleaned missing values (handled missing customer IDs)
* Normalized data into relational schema:

  * `customers`
  * `stocks`
  * `transactions`
* Built SQL queries to aggregate customer-level metrics

---

### 2. Feature Engineering (RFM)

Constructed key behavioral features:

* **Recency** – days since last purchase
* **Frequency** – number of transactions
* **Monetary** – total spending

Additional steps:

* Log transformation to handle skewed distributions
* Standardization using `StandardScaler`

---

### 3. Clustering (K-Means)

* Applied K-Means clustering on scaled RFM features
* Evaluated optimal number of clusters using:

  * Elbow Method
  * Silhouette Score
* Selected **K = 5** to balance statistical quality and business interpretability

---

### 4. Customer Segments Identified

* **Champions** → High spend, frequent, recent customers
* **Regulars** → Consistent but moderate spending customers
* **New Customers** → Recently acquired with low activity
* **At-Risk / Lost Customers** → Previously active but no recent purchases
* **Low-Value Customers** → Low frequency and spending

---

## 📈 Key Insights

* A small group of customers contributes disproportionately to revenue
* Clear distinction between new, loyal, and churned customers
* Segmentation enables targeted strategies such as:

  * Retention campaigns for at-risk users
  * Loyalty rewards for high-value customers

---

## ▶️ How to Run

1. Download dataset from the link above
2. Place `Online Retail.csv` in the project root
3. Run SQL pipeline:

   ```bash
   psql -d retail -f sql/schema_and_etl.sql
   ```
4. Run the Python notebook/script for clustering

---

## 📁 Project Structure

```
customer-segmentation-rfm/
│
├── schema_and_etl.sql
│
├── egmentation.ipynb
│
├── README.md
└── .gitignore
```

---

## 🧠 Key Learnings

* Importance of data modeling and SQL in ML pipelines
* Impact of outliers and preprocessing on clustering results
* Trade-off between statistical metrics (silhouette score) and business interpretability
* Small data cleaning decisions can significantly affect model outcomes

---

## 🚀 Future Improvements

* Incorporate return behavior as a feature
* Experiment with alternative clustering methods (DBSCAN, Hierarchical)
* Deploy as an interactive dashboard for business users

