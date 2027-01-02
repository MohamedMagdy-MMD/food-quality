# Food quality and label completeness

**Mohamed Magdy** · SQL Server · Power BI · DAX

**More than one in four product records lacked a nutrition grade.**

[![Food quality and label completeness · Overview](previews/overview.png)](previews/overview.png)

<details>
<summary>Explore nutrition, benchmarking, labelling</summary>

### Nutrition

[![Food quality and label completeness · Nutrition](previews/nutrition.png)](previews/nutrition.png)

### Benchmarking

[![Food quality and label completeness · Benchmarking](previews/benchmarking.png)](previews/benchmarking.png)

### Labelling

[![Food quality and label completeness · Labelling](previews/labelling.png)](previews/labelling.png)

</details>

## Key insights

- Of 356,001 Open Food Facts records, 254,882 had a grade and 101,119 were ungraded. Excluding missing grades changes the population being compared.
- 2,087 sugary snacks combined a D or E grade with a precautionary text or allergen-field review flag.

## Business impact

Route these records to a joint nutrition and labelling review. Verify the packaging at source and track confirmed corrections. Missing metadata alone cannot establish a safety issue.

## Dataset & resources

[Find matching data on Kaggle](https://www.kaggle.com/datasets/openfoodfacts/world-food-facts) · [Power BI layout](power-bi/report-pbir.zip)

Import `en.openfoodfacts.org.products.tsv` with a tab delimiter. The project used 356,001 records, including 101,119 without a grade. Retain those rows when computing coverage.

Select **Download** on Kaggle. Sign-in may be required. This listing is a reference for reproduction. The exact original download version is unconfirmed.

---

## Project files

- [powerbi/Measures.dax](<powerbi/Measures.dax>)
- [sql/00_database.sql](<sql/00_database.sql>)
- [sql/01_stage.sql](<sql/01_stage.sql>)
- [sql/02_publish.sql](<sql/02_publish.sql>)
- [sql/03_evidence.sql](<sql/03_evidence.sql>)
- [sql/04_worklists.sql](<sql/04_worklists.sql>)
- [sql/05_drivers.sql](<sql/05_drivers.sql>)
- [sql/06_consistency.sql](<sql/06_consistency.sql>)
- [sql/07_joint_queue.sql](<sql/07_joint_queue.sql>)
- [tests/live.dax](<tests/live.dax>)
- [tests/performance.dax](<tests/performance.dax>)
- [tests/probe.dax](<tests/probe.dax>)

## Working with the code

The SQL scripts target SQL Server. Review schema names and input requirements in a separate development database before running any setup scripts. DAX definitions and checks depend on matching tables and relationships in Power BI.

This public edition contains selected analysis code. Source records, local connections, imported report files and query outputs are excluded. The scripts require the corresponding dataset and model to run.

## Power BI report layout

[Download the PBIR report definition](power-bi/report-pbir.zip) · 4 report pages · 41 visual definitions

This archive contains the report layout and field bindings. It excludes the semantic model, imported data, external images and custom branding. To render the visuals in Power BI Desktop, extract the archive and place a compatible model in a sibling folder named `food-quality.SemanticModel`. Open `definition.pbir` inside the report folder. The layout alone cannot display live values.

[View Mohamed Magdy’s portfolio](https://github.com/MohamedMagdy-MMD)
