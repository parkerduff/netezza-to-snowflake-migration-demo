# Banking Data Warehouse — Legacy System

This repository contains the legacy data warehouse artifacts for a banking institution migrating from **IBM Netezza + DataStage** to **Snowflake + dbt**.

## Current Architecture

| Component | Technology |
|-----------|-----------|
| **Database** | IBM Netezza |
| **ETL** | IBM DataStage |
| **Architecture** | Flat tables with DISTRIBUTE ON |

## Repository Structure

```
├── legacy_netezza/              # Netezza warehouse artifacts
│   ├── ddl/                     # Table definitions
│   │   ├── accounts.sql         # Account master (DISTRIBUTE ON account_id)
│   │   ├── customers.sql        # Customer master (DISTRIBUTE ON customer_id)
│   │   └── orders.sql           # Transaction detail (DISTRIBUTE ON account_id)
│   └── sql/                     # Transformation SQL
│       └── order_transform.sql  # Daily balance snapshot aggregation
│
├── datastage/                   # DataStage ETL pipelines
│   └── jobs/
│       ├── load_accounts.xml    # 7-stage account load pipeline
│       └── load_orders.xml      # Transaction load pipeline
│
├── migration_context/           # Migration planning artifacts
│   ├── lineage/                 # Table-level lineage
│   ├── metrics/                 # Business metric definitions
│   └── validation/              # Migration validation rules
│
├── data/                        # Sample data extracts from Netezza
│   ├── customers.csv            # Customer master extract
│   ├── orders.csv               # Account master extract
│   └── payments.csv             # Transaction detail extract
│
├── models/                      # dbt project (empty — target for migration)
│   ├── staging/
│   ├── intermediate/
│   └── marts/
│
├── dbt_project.yml              # dbt project config (target: Snowflake)
├── profiles.yml                 # Snowflake connection config
└── requirements.txt             # Python dependencies
```

## Migration Target

The target architecture is a 3-layer Snowflake warehouse:

1. **Raw layer** — Initial data load via Qlik Replicate
2. **Data vault layer** — Transformation via dbt (hubs, satellites, links)
3. **Star schema layer** — Reporting exposure via dbt marts
