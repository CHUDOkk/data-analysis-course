SELECT d.lei, f.name, COUNT(*) AS total,
       SUM(CASE WHEN d.income IS NULL THEN 1 ELSE 0 END) AS missing,
       SUM(CASE WHEN d.action_taken = 3 THEN 1 ELSE 0 END) AS denials
FROM decisions d LEFT JOIN filers f ON d.lei = f.lei
WHERE d.action_taken IN (1, 2, 3)
GROUP BY d.lei, f.name ORDER BY d.lei;
