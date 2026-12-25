# UPI Fraud Detection Using Machine Learning

## Project Overview

UPI Fraud Detection is a machine learning-based project designed to identify potentially fraudulent Unified Payments Interface (UPI) transactions.

The project uses synthetic transaction data to perform data analysis, identify suspicious transaction patterns, train machine learning models, and predict fraudulent transactions.

It combines Python, SQL, Power BI, Machine Learning, and Streamlit to demonstrate an end-to-end data science workflow.

## Objectives

- Analyze UPI transaction patterns using Exploratory Data Analysis (EDA).
- Identify suspicious transaction behaviours.
- Perform data cleaning and feature engineering.
- Store and analyze transaction data using MySQL.
- Build and compare machine learning classification models.
- Evaluate model performance using appropriate metrics.
- Develop an interactive fraud detection application using Streamlit.
- Visualize transaction insights using Power BI.

## Technology Stack

| Category | Tools |
|---|---|
| Programming | Python |
| Data Analysis | Pandas, NumPy |
| Visualization | Matplotlib, Seaborn |
| Database | MySQL |
| Machine Learning | Scikit-learn, XGBoost |
| Business Intelligence | Power BI |
| Application | Streamlit |
| Development | Google Colab, MySQL Workbench |

## Project Workflow

1. Synthetic UPI transaction data generation.
2. Data cleaning and preprocessing.
3. Exploratory Data Analysis.
4. SQL-based transaction analysis.
5. Feature engineering.
6. Machine learning model training.
7. Model comparison and evaluation.
8. Chronological validation and testing.
9. Model reliability and synthetic-data bias assessment.
10. Interactive Streamlit application development.
11. Power BI dashboard development.

## Machine Learning Models

The project compares multiple classification algorithms, including:

- Logistic Regression
- Random Forest
- XGBoost

XGBoost was selected as the final model based on the chronological validation results.

## Model Performance

Final XGBoost model performance on the chronological test dataset:

| Metric | Result |
|---|---:|
| Accuracy | 99.80% |
| Precision | 100.00% |
| Recall | 96.51% |
| F1-Score | 98.22% |
| ROC-AUC | 1.0000 |
| PR-AUC | 1.0000 |

The selected decision threshold was approximately 0.87.

**Important:** These results are based on synthetic data generated using predefined fraud patterns. They do not establish real-world UPI fraud detection performance. The model may learn generator-specific patterns and requires validation on representative real-world data before practical use.

## Streamlit Application

The application provides two major functionalities:

### 1. Individual Transaction Prediction
- Enter transaction details.
- Calculate fraud probability.
- Classify transactions as potentially fraudulent or likely legitimate.

### 2. Bulk Transaction Prediction
- Upload a CSV file containing the required model features.
- Generate predictions for multiple transactions.
- View fraud probabilities and classifications.
- Download prediction results as a CSV file.

## Project Structure

```text
UPI_Fraud_Detection/
│
├── data/
│   ├── upi_transactions_synthetic.csv
│   └── upi_transactions_clean.csv
│
├── notebooks/
│   └── UPI_Fraud_Detection.ipynb
│
├── models/
│   ├── xgboost_fraud_model.pkl
│   └── fraud_threshold.pkl
│
├── sql/
│   └── upi_fraud_detection_sql.sql
│
├── powerbi/
│   └── UPI_Fraud_Detection.pbix
│
└── README.md
```

## How to Run the Application

### Step 1: Clone the repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
cd UPI_Fraud_Detection
```

### Step 2: Install dependencies

```bash
pip install streamlit pandas numpy joblib xgboost scikit-learn
```

### Step 3: Run the application

```bash
streamlit run app.py
```

Make sure the trained model and threshold files are available in the locations expected by the application.

## Limitations

- The dataset is synthetically generated.
- Fraud patterns are predefined by the data generator.
- Model performance may not generalize to real-world transactions.
- Some engineered features require historical transaction information.
- The application is an educational proof of concept, not a production banking security system.

## Future Improvements

- Evaluate the model using representative real-world transaction data.
- Introduce real-time transaction monitoring.
- Improve feature engineering and fraud pattern detection.
- Implement model drift monitoring.
- Improve application security and deployment.
- Explore explainable AI techniques for fraud predictions.

## Author

**Darshan Salunkhe**

B.Tech – Computer Engineering

Interested in Data Science, Machine Learning, and Data Analytics.