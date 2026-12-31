IF DB_NAME() <> 'Food_Quality_Intelligence' OR NOT EXISTS(SELECT 1 FROM audit.Project WHERE ProjectId='MMD19') THROW 51001,'Wrong database',1;
IF OBJECT_ID('core.Flow') IS NOT NULL THROW 51002,'Already published',1;
DROP TABLE IF EXISTS staging.Incoming;
CREATE TABLE staging.Incoming(RowID int NOT NULL,Code nvarchar(512),Product nvarchar(800),
MarketName nvarchar(400) COLLATE Latin1_General_100_BIN2 NOT NULL,
FoodGroup nvarchar(400) COLLATE Latin1_General_100_BIN2 NOT NULL,
BrandName nvarchar(400) COLLATE Latin1_General_100_BIN2 NOT NULL,
Band nvarchar(400) COLLATE Latin1_General_100_BIN2 NOT NULL,
Coverage nvarchar(400) COLLATE Latin1_General_100_BIN2 NOT NULL,
PanelState nvarchar(400) COLLATE Latin1_General_100_BIN2 NOT NULL,
HasName int, HasBrand int, HasQuantity int, HasIngredients int, HasAllergen int, HasTrace int, Additives int, Sugar int, Salt int, SatFat int, Fat int, Protein int, Carbs int, Energy int, InvalidFields int, CompletePanel int, Graded int, DE int);
