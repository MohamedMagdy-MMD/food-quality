# Food quality and label completeness

**Mohamed Magdy** · SQL Server · Power BI · DAX

Which products should a reviewer inspect first? The analysis separates missing label information from poor nutrition grades in Open Food Facts and examines where those two issues overlap.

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
