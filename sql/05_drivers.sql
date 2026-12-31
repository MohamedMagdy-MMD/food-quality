-- Independent supporting cuts. Milligrams are divided by 1,000 before aggregation.
SELECT MarketName,BrandName,FoodGroup,SUM(Graded) AS Scored,SUM(DE) AS ReviewCount,AVG(1e0*Graded) AS GradeCoverage,
SUM(DE)*1e0/NULLIF(SUM(Graded),0) AS ReviewShare
FROM analytics.Products
WHERE MarketName='France' AND BrandName IN ('Carrefour','Auchan')
GROUP BY MarketName,BrandName,FoodGroup HAVING SUM(Graded)>=100 ORDER BY FoodGroup,BrandName;
GO
WITH flags AS (
 SELECT *, IIF(Sugar>Carbs OR SatFat>Fat,1,0) AS Discrepancy
 FROM analytics.Products WHERE FoodGroup='Sugary snacks' AND Graded=1
)
SELECT DE,COUNT(*) AS Products,COUNT(Sugar) AS SugarBase,AVG(Sugar/1e3) AS SugarMean,COUNT(SatFat) AS SFA_Base,AVG(SatFat/1e3) AS SFA_Mean,
SUM(Discrepancy) AS Flagged,
AVG(CASE WHEN Discrepancy=0 THEN Sugar/1e3 END) AS SugarSensitivity,
AVG(CASE WHEN Discrepancy=0 THEN SatFat/1e3 END) AS SFA_Sensitivity
FROM flags GROUP BY DE ORDER BY DE;
GO
SELECT SUM(IIF(Sugar>Carbs,1,0)) AS SugarAboveCarbs,SUM(IIF(SatFat>Fat,1,0)) AS SaturatedAboveFat,
SUM(IIF(Sugar>Carbs OR SatFat>Fat,1,0)) AS UniqueFlagged,
SUM(IIF(Sugar>Carbs OR SatFat>Fat OR InvalidFields>0,1,0)) AS TotalCheck,
AVG(CASE WHEN Sugar<=Carbs OR Carbs IS NULL THEN Sugar/1e3 END) AS AdjustedSugar,
AVG(CASE WHEN SatFat<=Fat OR Fat IS NULL THEN SatFat/1e3 END) AS AdjustedSFA
FROM core.Flow;
GO
SELECT MarketName,COUNT(*) AS Records,SUM(Graded) AS Scored,SUM(DE) AS ReviewCount,
SUM(IIF(FoodGroup='Unclassified',1,0)) AS MissingGroup,
SUM(IIF(Graded=0 AND CompletePanel=0,1,0)) AS FirstRepair
FROM analytics.Products WHERE MarketName IN ('France','United States') GROUP BY MarketName;
GO
SELECT COUNT(*) AS HasTrace,SUM(IIF(HasIngredients=0,1,0)) AS MissingText,
SUM(IIF(HasIngredients=1,1,0)) AS WithIngredients
FROM core.Flow WHERE HasTrace=1 AND HasAllergen=0;
GO
SELECT HasIngredients, COUNT(*) AS Products,COUNT(Additives) AS KnownCounts,SUM(IIF(Additives>0,1,0)) AS WithAdditives,AVG(1e0*Additives) AS MeanCount
FROM core.Flow GROUP BY HasIngredients ORDER BY HasIngredients;
GO
SELECT FoodGroup,COUNT(*) AS Records, SUM(Graded) AS Graded,SUM(DE) AS ReviewCount,
SUM(IIF(HasTrace=1 AND HasAllergen=0,1,0)) AS TraceQueue,
SUM(IIF(HasTrace=1 AND HasAllergen=0 AND DE=1,1,0)) AS JointReview
FROM analytics.Products GROUP BY FoodGroup ORDER BY JointReview DESC;
