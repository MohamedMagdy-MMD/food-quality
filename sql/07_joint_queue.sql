SELECT RowID,Code,Product,BrandName,MarketName,Band,
Sugar/1000. AS Sugar_g, SatFat/1000. AS SatFat_g,
IIF(Sugar>Carbs OR SatFat>Fat OR InvalidFields>0,1,0) AS CheckComposition,
HasIngredients AS IngredientsRecorded
FROM analytics.Products
WHERE FoodGroup='Sugary snacks' AND DE=1 AND HasTrace=1 AND HasAllergen=0
ORDER BY MarketName,BrandName,RowID;
