# IT23439078 – DWBI Assignment 1

Data warehouse and BI solution for the **DataCo Supply Chain** dataset. 

The project covers end‑to‑end DWBI work:
- Source data profiling and star/accumulating‑fact design in a Jupyter notebook
- SQL Server data warehouse and staging schema
- SSIS ETL packages to load staging tables and maintain an accumulating fact table
- Architecture and ER diagrams for documentation

> This repository corresponds to **IT3021 / IT23439078 DWBI – Assignment 1 (2026)**. The original assignment briefs are kept as PDFs in the root folder.

---

## Repository Structure

- `notebook.ipynb`
  - Jupyter Notebook: **DataCo Supply Chain Dataset Analysis**.
  - Profiles the three source files, identifies grain, fact measures, and candidate dimensions.
  - Proposes the star schema and the accumulating fact design (order item lifecycle).

- `dataset/`
  - `DataCoSupplyChainDataset.csv` – main transactional supply chain data (order item level).
  - `DescriptionDataCoSupplyChain.csv` – column metadata / descriptions.
  - `tokenized_access_logs.csv` – optional clickstream / access‑log data.

- `SQL Scripts/`
  - Data warehouse and staging DDL + validation scripts. The key ones are:
    - `01_Create_DimDate.sql`
    - `02_Create_DimCustomer.sql`
    - `03_Create_DimProduct.sql`
    - `04_Create_DimCategory.sql`
    - `05_Create_DimDepartment.sql`
    - `06_Create_DimShipping.sql`
    - `07_Create_DimOrder.sql`
    - `08_Create_FactOrderItem.sql`
    - `11_Create_Staging_Tables.sql`
    - `16_Create_AccumFact_Update_View.sql`
    - `17_Create_UpdateFactOrderItemAccum_Procedure.sql`
  - Additional scripts are for clearing test data, loading dimensions/fact, and validating/inspecting the load:
    - `09_Clear_TestData.sql`
    - `10_Verify_DW_Structure.sql`
    - `12_Validate_Staging_Load.sql`
    - `14_Validate_Staging_Data.sql`
    - `15_Verify_FactOrderItem_AccumColumns.sql`
    - `18_Test_AccumFact_Update_View.sql`
    - `19_Validate_Accumulating_Fact_Update.sql`
    - `20_Load_DimCustomer.sql`
    - `21_Load_DimProduct.sql`
    - `22_Load_DimCategory.sql`
    - `23_Load_DimDepartment.sql`
    - `24_Load_DimShipping.sql`
    - `25_Load_DimOrder.sql`
    - `26_Load_FactOrderItem.sql`
    - `27_Check_FactOrderItem_RowCount.sql`
    - `28_Check_Dimension_RowCounts.sql`
    - `test1_dw.sql`, `test2_Staging.sql` – ad‑hoc/testing scripts used during development.

- `DataCo_ETL/`
  - `DataCo_ETL.sln` – Visual Studio solution for the SSIS project.
  - `DataCo_ETL/DataCo_ETL.dtproj` – SSIS project file.
  - `DataCo_ETL/01_Load_Staging.dtsx` – package to load the CSV source into staging tables.
  - `DataCo_ETL/02_Update_Accumulating_Fact.dtsx` – package to update the accumulating fact table using staging and DW tables.
  - `Project.params` – SSIS project parameters (e.g., connection strings, file paths).

- `Diagrams/`
  - `Architecture_Diagram_DWBI.drawio`, `DWBI_Architecture.drawio.png` – high‑level architecture for the DWBI solution.
  - `DWBI_ER.drawio`, `ER.drawio.png` – ER / star schema diagrams.

- `Screenshots/`
  - Exported screenshots of key steps and results for the assignment (e.g., SSIS package design, successful package execution, SQL validation outputs, and sample query results), organised by task:
    - `Task4/` – notebook profiling / schema design evidence.
    - `Task5/` – SQL DW & staging implementation evidence.
    - `Task6/` – SSIS ETL and validation/query result evidence.

- Assignment briefs
  - `IT23439078_DWBI_Assignment_1.pdf` – student submission brief.
  - `IT3021 - DWBI - Assignment 1 - 2026.pdf` – original assignment description.

---

## Prerequisites

To run all parts of the project you will typically need:

- **Database & ETL**
  - Microsoft SQL Server (or SQL Server Developer Edition)
  - SQL Server Management Studio (SSMS) or equivalent client
  - Visual Studio with **SQL Server Data Tools (SSDT)** / Integration Services extension (to open and run SSIS packages)

- **Notebook & Data Profiling**
  - Python 3.x
  - `pip` and the following Python packages:
    - `pandas`
    - `jupyter` (or VS Code with the Jupyter extension)

---

## 1. Database Setup (SQL Server)

1. Create a new database for the DataCo DWBI solution (e.g. `DataCoDW`).
2. Open the scripts under `SQL Scripts/` in SSMS.
3. Run the schema creation scripts in a logical order, for example:
   1. Dimensions:
      - `01_Create_DimDate.sql`
      - `02_Create_DimCustomer.sql`
      - `03_Create_DimProduct.sql`
      - `04_Create_DimCategory.sql`
      - `05_Create_DimDepartment.sql`
      - `06_Create_DimShipping.sql`
      - `07_Create_DimOrder.sql`
   2. Fact table:
      - `08_Create_FactOrderItem.sql`
   3. Staging:
      - `11_Create_Staging_Tables.sql`
   4. Accumulating fact support objects:
      - `16_Create_AccumFact_Update_View.sql`
      - `17_Create_UpdateFactOrderItemAccum_Procedure.sql`
4. (Optional but recommended) Run the validation scripts:
   - `10_Verify_DW_Structure.sql`
   - `12_Validate_Staging_Load.sql`
   - `14_Validate_Staging_Data.sql`
   - `15_Verify_FactOrderItem_AccumColumns.sql`
   - `18_Test_AccumFact_Update_View.sql`

If needed, `09_Clear_TestData.sql` can be used to clear test data between ETL runs.

---

## 2. ETL Packages (SSIS)

1. Open `DataCo_ETL/DataCo_ETL.sln` in Visual Studio with SSIS support.
2. Review and configure **connection managers**:
   - Point the **flat file** connections to the CSVs under `dataset/`.
   - Point the **OLE DB** / database connections to your DW / staging database.
3. If required, adjust `Project.params` (e.g., paths, database names).
4. Execute the packages in order:
   1. `01_Load_Staging.dtsx` – loads the CSV files into staging tables.
   2. `02_Update_Accumulating_Fact.dtsx` – populates/refreshes the accumulating fact table from staging and DW dimensions.
5. Use the SQL validation scripts to confirm that the data has been loaded correctly.

---

## 3. Exploratory Notebook

The `notebook.ipynb` walks through:
- Loading and profiling the three source CSV files
- Identifying grain, measures, and dimensions
- Designing the star schema and the accumulating fact table
- Deriving accumulating‑fact fields such as `accm_txn_create_time`, `accm_txn_complete_time`, and `txn_process_time_days`

To run it locally:

```bash
pip install pandas jupyter
jupyter notebook notebook.ipynb
```

Or open it directly in VS Code with the Jupyter extension.

Make sure the working directory contains the `dataset/` folder so that the relative file paths used in the notebook resolve correctly.

---

## 4. Diagrams & Documentation

- Use the `.drawio` files in `Diagrams/` with the **draw.io / diagrams.net** editor (or VS Code draw.io extension) to view or modify:
  - Overall DWBI architecture
  - ER/star schema for the DataCo data warehouse
- The `.png` files provide quick previews without needing an editor.

---

## 5. Notes

- This project is intended for **academic / learning purposes**.
- The DataCo dataset is included only for assignment work and experimentation.
- If you adapt this solution elsewhere, review and update connection strings, database names, and any environment‑specific settings.
