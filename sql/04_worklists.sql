-- Trace and allergen fields are separate. Inspect source labels before editing a record.
SELECT RowID,Code,Product,MarketName,BrandName,FoodGroup FROM analytics.Products
WHERE HasTrace=1 AND HasAllergen=0 ORDER BY MarketName,BrandName,RowID;
-- Missing panel fields for ungraded products, sorted for batch follow-up.
SELECT RowID, Code,Product,MarketName,BrandName,PanelState,
IIF(Sugar IS NULL,1,0) AS CheckSugar,IIF(Salt IS NULL,1,0) AS CheckSalt,
IIF(SatFat IS NULL,1,0) AS CheckSatFat,IIF(Energy IS NULL,1,0) AS CheckEnergy,
IIF(Protein IS NULL,1,0) AS CheckProtein,IIF(Fat IS NULL,1,0) AS CheckFat,
IIF(Carbs IS NULL,1,0) AS CheckCarbs
FROM analytics.Products WHERE Graded=0 AND CompletePanel=0 ORDER BY MarketName,PanelState,BrandName;
-- Prioritise comparisons in like categories and check the underlying package.
SELECT Code,Product,MarketName,BrandName,Band,Sugar/1000. AS Sugar_g,SatFat/1000. AS SatFat_g FROM analytics.Products
WHERE DE=1 AND FoodGroup='Sugary snacks' ORDER BY MarketName,BrandName,Sugar DESC;
SELECT Code,Product,BrandName,MarketName,InvalidFields FROM analytics.Products WHERE InvalidFields>0;
