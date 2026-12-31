IF DB_NAME() <> 'Food_Quality_Intelligence' OR NOT EXISTS(SELECT 1 FROM audit.Project WHERE ProjectId='MMD19') THROW 51001,'Wrong database',1;
SET XACT_ABORT ON;
IF (SELECT COUNT_BIG(*) FROM staging.Incoming)<>356001 THROW 51003,'Unexpected row count',1;
CREATE TABLE audit.RefreshProbe(Token int NOT NULL);
INSERT audit.RefreshProbe VALUES(19101);
CREATE TABLE core.Market(MarketID int IDENTITY PRIMARY KEY, MarketName nvarchar(400) COLLATE Latin1_General_100_BIN2 NOT NULL UNIQUE);
INSERT core.Market(MarketName) SELECT DISTINCT MarketName FROM staging.Incoming ORDER BY 1;
CREATE TABLE core.Family(FamilyID int IDENTITY PRIMARY KEY, FoodGroup nvarchar(400) COLLATE Latin1_General_100_BIN2 NOT NULL UNIQUE);
INSERT core.Family(FoodGroup) SELECT DISTINCT FoodGroup FROM staging.Incoming ORDER BY 1;
CREATE TABLE core.Brand(BrandID int IDENTITY PRIMARY KEY, BrandName nvarchar(400) COLLATE Latin1_General_100_BIN2 NOT NULL UNIQUE);
INSERT core.Brand(BrandName) SELECT DISTINCT BrandName FROM staging.Incoming ORDER BY 1;
CREATE TABLE core.Grade(GradeID int IDENTITY PRIMARY KEY, Band nvarchar(400) COLLATE Latin1_General_100_BIN2 NOT NULL UNIQUE);
INSERT core.Grade(Band) SELECT DISTINCT Band FROM staging.Incoming ORDER BY 1;
CREATE TABLE core.LabelState(LabelStateID int IDENTITY PRIMARY KEY, Coverage nvarchar(400) COLLATE Latin1_General_100_BIN2 NOT NULL UNIQUE);
INSERT core.LabelState(Coverage) SELECT DISTINCT Coverage FROM staging.Incoming ORDER BY 1;
CREATE TABLE core.Panel(PanelID int IDENTITY PRIMARY KEY, PanelState nvarchar(400) COLLATE Latin1_General_100_BIN2 NOT NULL UNIQUE);
INSERT core.Panel(PanelState) SELECT DISTINCT PanelState FROM staging.Incoming ORDER BY 1;
CREATE TABLE core.Flow(RowID int NOT NULL PRIMARY KEY NONCLUSTERED, 
MarketID int NOT NULL REFERENCES core.Market(MarketID),
FamilyID int NOT NULL REFERENCES core.Family(FamilyID),
BrandID int NOT NULL REFERENCES core.Brand(BrandID),
GradeID int NOT NULL REFERENCES core.Grade(GradeID),
LabelStateID int NOT NULL REFERENCES core.LabelState(LabelStateID),
PanelID int NOT NULL REFERENCES core.Panel(PanelID),
HasName int, HasBrand int, HasQuantity int, HasIngredients int, HasAllergen int, HasTrace int, Additives int, Sugar int, Salt int, SatFat int, Fat int, Protein int, Carbs int, Energy int, InvalidFields int, CompletePanel int, Graded int, DE int);
INSERT core.Flow
SELECT RowID,Market.MarketID,
Family.FamilyID,
Brand.BrandID,
Grade.GradeID,
LabelState.LabelStateID,
Panel.PanelID,
HasName, HasBrand, HasQuantity, HasIngredients, HasAllergen, HasTrace, Additives, Sugar, Salt, SatFat, Fat, Protein, Carbs, Energy, InvalidFields, CompletePanel, Graded, DE
FROM staging.Incoming i
JOIN core.Market ON Market.MarketName=i.MarketName
JOIN core.Family ON Family.FoodGroup=i.FoodGroup
JOIN core.Brand ON Brand.BrandName=i.BrandName
JOIN core.Grade ON Grade.Band=i.Band
JOIN core.LabelState ON LabelState.Coverage=i.Coverage
JOIN core.Panel ON Panel.PanelState=i.PanelState;
IF (SELECT COUNT_BIG(*) FROM core.Flow)<>356001 THROW 51004,'Join loss',1;
CREATE CLUSTERED COLUMNSTORE INDEX CCI_Flow ON core.Flow;
CREATE UNIQUE CLUSTERED INDEX ix_Row ON staging.Incoming(RowID);
UPDATE STATISTICS core.Flow WITH FULLSCAN;
GO
CREATE OR ALTER VIEW reporting.ConnectionCheck AS SELECT ProjectId,InstalledAt,Token AS Anchor FROM audit.Project CROSS JOIN audit.RefreshProbe;
GO
CREATE VIEW reporting.Market AS SELECT * FROM core.Market;
GO
CREATE VIEW reporting.Family AS SELECT * FROM core.Family;
GO
CREATE VIEW reporting.Brand AS SELECT * FROM core.Brand;
GO
CREATE VIEW reporting.Grade AS SELECT * FROM core.Grade;
GO
CREATE VIEW reporting.LabelState AS SELECT * FROM core.LabelState;
GO
CREATE VIEW reporting.Panel AS SELECT * FROM core.Panel;
GO
CREATE VIEW reporting.Flow AS SELECT * FROM core.Flow;
GO
CREATE VIEW analytics.Products AS
SELECT f.*,i.Code,i.Product,MarketName, FoodGroup, BrandName, Band, Coverage, PanelState
FROM core.Flow f JOIN staging.Incoming i ON f.RowID=i.RowID;
GO
CREATE VIEW quality.ReviewQueue AS
SELECT RowID,Code,Product,BrandName,MarketName,FoodGroup,PanelState,Coverage,Band,InvalidFields
FROM analytics.Products WHERE InvalidFields>0 OR CompletePanel=0 OR Graded=0 OR HasIngredients=0 OR (HasTrace=1 AND HasAllergen=0);
