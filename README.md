# 🛡️ TransactIQ - AML & KYC Analytics

![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?logo=powerbi&logoColor=black)
![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?logo=mysql&logoColor=white)
![Excel](https://img.shields.io/badge/Excel-Data%20Source-217346?logo=microsoft-excel&logoColor=white)
![AML/KYC](https://img.shields.io/badge/Domain-AML%20%2F%20KYC-blue)
![Compliance](https://img.shields.io/badge/Compliance-FATF%20%7C%20OFAC%20%7C%20UN%20%7C%20EU%20%7C%20OFSI%20%7C%20PEP-orange)


**AML & KYC Analytics | Powered by Udhayakumar Ravi**

An end-to-end Anti-Money Laundering (AML) and Know Your Customer (KYC) analytics solution built on Power BI, backed by a structured MySQL database (`aml_kyc_analytics`) and seeded via Excel data files. TransactIQ delivers real-time compliance intelligence across customer risk profiling, transaction monitoring, EDD workflows, and SAR/STR regulatory reporting.

---

## 📁 Repository Structure

```
TransactIQ-AML-KYC-Analytics/
│
├── 📊 Dashboard/
│   └── Folder/
│   ├── TransactIQ_AML_KYC_Analytics.pbix
│   └── Screenshots/
│       ├── AML_Executive_Command_Center.png
│       ├── Client_Onboarding_KYC_Compliance.png
│       ├── Customer_Risk_EDD_Management.png
│       ├── Transaction_Monitoring_Sanctions_Alerts.png
│       ├── AML_Case_Management_SLA_Control.png
│       └── SAR_STR_Filing_Regulatory_Reporting.png
│
├── 📂 Excel_Data/
│   ├── kyc_profiles.xlsx
│   ├── customers.xlsx
│   ├── transactions.xlsx
│   ├── country_risk.xlsx
│   ├── accounts.xlsx
│   └── sanctions_list.xlsx
│
├── 🗄️ SQL/
│   ├── create_database_aml_kyc_analytics.sql
│   ├── create_tables.sql
│   ├── create_customer_risk_scoring.sql
│   ├── create_aml_alerts.sql
│   ├── create_edd_workflow.sql
│   ├── create_aml_cases.sql
│   ├── create_sla_tracking.sql
│   └── create_sar_str_filing.sql
│
└── README.md
```

---

## 🎯 Project Overview

| Attribute | Detail |
|----------|--------|
| Tool | Power BI Desktop |
| Database | MySQL - aml_kyc_analytics |
| Customers | 100 |
| Countries | 5 (India, USA, UK, UAE, Singapore) |
| Transactions | 996 (Nov 11 – Dec 25) |
| Alerts Generated | 407 |
| EDD Cases | 21 |
| SAR/STR Required | 10 |
| KYC Completion | 97% |

---

## 📊 Dashboard Pages - TransactIQ Overview  

**Page 1 - AML Executive Command Center**  

![AML Executive Command Center](Dashboard/Screenshots/AML_Executive_Command_Center.jpg)
  
A centralized view for compliance leadership, delivering real-time visibility into AML exposure. It consolidates customer onboarding, KYC health, alerts, EDD cases, and regulatory reporting into a single decision-making layer.  

**Page 2 - Client Onboarding & KYC Compliance** 

![Client Onboarding & KYC Compliance](Dashboard/Screenshots/Client_Onboarding_KYC_Compliance.jpg)

Focuses on the first line of defense - customer identification. It highlights KYC completeness, ID validation gaps, and flags incomplete profiles that pose regulatory risk if left unresolved.  

**Page 3 - Customer Risk & EDD Management**  

![Customer Risk & EDD Management](Dashboard/Screenshots/Customer_Risk_EDD_Management.jpg)

Segments customers into risk tiers and tracks Enhanced Due Diligence (EDD) cases. Provides visibility into high-risk customers, investigation progress, and escalation status to ensure effective risk handling.  

**Page 4 - Transaction Monitoring, Sanctions & Alerts**  

![Transaction Monitoring, Sanctions & Alert](Dashboard/Screenshots/Transaction_Monitoring_Sanctions_Alerts.jpg)

Captures suspicious activity across transactions, generating alerts based on AML typologies and sanctions screening. Acts as the intelligence layer driving investigations.  

**Page 5 - AML Case Management & SLA Control**

![AML Case Management & SLA Control](Dashboard/Screenshots/AML_Case_Management_SLA_Control.jpg)

Monitors the lifecycle of EDD cases, analyst workload, and SLA adherence. Identifies delays and ensures timely investigation to meet compliance standards.  

**Page 6 - SAR / STR Filing & Regulatory Reporting**  

![SAR_STR Filing & Regulatory Reporting](Dashboard/Screenshots/SAR_STR_Filing_Regulatory_Reporting.jpg)

Tracks regulatory filings for confirmed suspicious activity, ensuring reporting accuracy, timeliness, and audit readiness.

---

## 🔗 Data Model

```
dim_Country
    └── dim_Customer
            ├── dim_Accounts
            │       ├── fact_Transactions
            │       └── fact_Alerts
            ├── dim_CustomerRisk
            ├── dim_KYC
            ├── dim_Sanctions
            ├── fact_EDD
            ├── fact_SAR
            └── fact_Cases
                    └── fact_SLA
```

---

## 📈 Key Metrics Summary

| Metric | Value |
|--------|------|
| Total Customers | 100 |
| KYC Completion Rate | 97% |
| Total Transactions (45 days) | 996 |
| Total Alerts | 407 |
| Alert → EDD Conversion | 5.16% |
| EDD Cases | 21 |
| Sanctions Matched | 6 (incl. 2 PEP) |
| SAR/STR Filed | 10 |
| SAR Conversion Rate | 47.6% |
| SLA Compliance Rate | 71.4% |

---

## 🌍 Customer Distribution

| Country | Customers | Risk |
|--------|----------|----------|
| India | 45 | Medium |
| USA | 17 | Low |
| UK | 14 | Low |
| UAE | 13 | Medium |
| Singapore | 11 | Low |

---

## ⚖️ Risk Distribution

| Category | Customers |
|----------|----------|
| Low Risk | 57 |
| Medium Risk | 22 |
| High Risk | 11 |
| Critical | 10 |

---

## 🛠️ Tech Stack

| Layer | Technology |
|------|-----------|
| Visualization | Power BI Desktop |
| Database | MySQL |
| Data Source | Microsoft Excel |
| Data Modeling | Star Schema |
| Compliance Framework | FATF, OFAC, UN, EU, OFSI, PEP |

---

## 📌 How to Use

1. Clone this repository  
2. Run SQL/create_database_aml_kyc_analytics.sql → create_tables.sql → create_customer_risk_scoring.sql → create_aml_alerts.sql → create_edd_workflow.sql → create_aml_cases.sql → create_sla_tracking.sql → create_sar_str_filing.sql in MySQL  
3. Import Excel files from Excel_Data/ into the respective tables  
4. Open Dashboard/TransactIQ_AML_KYC_Analytics.pbix in Power BI Desktop  
5. Update the MySQL connection string to your local server  
6. Refresh data and explore all 6 dashboard pages  

---

## 👤 Author

**Udhayakumar Ravi**  
AML & KYC Analytics | Power BI | SQL | Microsoft Excel | Compliance Intelligence  

---

## 📄 License

This project is for educational and portfolio demonstration purposes.

---

## 🚀 TransactIQ - Where Compliance Meets Intelligence.
