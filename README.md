# MarikhPay Transaction Analytics

## Overview

End-to-end transaction analytics solution developed for **MarikhPay** to monitor business performance, transaction quality and operational KPIs across **Kiosk** and **Web** channels.
The project combines SQL, dbt and Power BI to transform raw transaction data into business-ready dashboards for daily operational reporting.

---
## Tech Stack

* SQL (MariaDB)
* dbt
* Power BI
* DAX
* Git / GitHub

---

## Data Pipeline

```
Raw Transaction Tables
        ↓
dbt Staging Models
        ↓
Fact & Dimension Models
        ↓
Power BI Dashboards
```

---

## Dashboards

### Executive Overview
* Transaction Amount by DateTime
* Success vs Failed Trend
* Revenue by Telecom Operator
* Total Failed Amount By Telecom Operator
* Top Failure Reasons
* Revenue by Source

### Customer Analytics

* Top 10 Customers
* High Risk Customers
* Customer Transaction Heatmap
* Failure Rate per Customer
* Revenue Contribution by Customer

### Operational Monitoring

* Failure Spike
* Duplicate Transaction Spike
* TimeOut Monitoring
* Revenue Loss Trend
* Outage per Operator

### KPI
* Total Revenue
* Success Rate
* Revenue Lost
* Customer Count
* Average Transaction Anount

---

## Repository Structure

```
dbt/
powerbi/
README.md
```

---

## Business Objective

Provide business and operations teams with a centralized view of transaction performance, identify operational issues quickly and support data-driven decision making across MarikhPay services.

---

## Skills Demonstrated

* Data Modeling
* SQL
* dbt Transformations
* KPI Design
* Power BI Dashboard Development
* Business Intelligence
