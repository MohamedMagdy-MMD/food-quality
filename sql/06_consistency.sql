-- Non-destructive review. Rounding and source units require verification.
SELECT RowID,Code,Product,BrandName,MarketName,FoodGroup,
Sugar/1000. AS Sugar_g,Carbs/1000. AS Carbs_g,SatFat/1000. AS SatFat_g,Fat/1000. AS Fat_g,InvalidFields
FROM analytics.Products
WHERE Sugar>Carbs OR SatFat>Fat OR InvalidFields>0 ORDER BY MarketName,BrandName,RowID;
