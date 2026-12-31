-- Run through src/bootstrap.py on a local Developer instance.
IF DB_ID(N'Food_Quality_Intelligence') IS NOT NULL
    THROW 51000, 'Database already exists. No action taken.', 1;
CREATE DATABASE [Food_Quality_Intelligence];
GO
ALTER DATABASE [Food_Quality_Intelligence] SET RECOVERY SIMPLE;
GO
USE [Food_Quality_Intelligence];
GO
CREATE SCHEMA staging;
GO
CREATE SCHEMA core;
GO
CREATE SCHEMA analytics;
GO
CREATE SCHEMA quality;
GO
CREATE SCHEMA reporting;
GO
CREATE SCHEMA audit;
GO
CREATE TABLE audit.Project (
    ProjectId varchar(32) PRIMARY KEY,
    InstalledAt datetime2(0) NOT NULL DEFAULT SYSUTCDATETIME()
);
INSERT audit.Project(ProjectId) VALUES ('MMD19');
GO
CREATE VIEW reporting.ConnectionCheck AS
SELECT ProjectId, InstalledAt, CAST(0 AS int) AS Anchor FROM audit.Project;
