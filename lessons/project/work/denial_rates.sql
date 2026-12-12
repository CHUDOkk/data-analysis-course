-- Вопрос №13: NULL — неизвестный доход.
WITH valid AS (SELECT * FROM decisions WHERE action_taken IN (1, 2, 3)),
groups AS (
    SELECT 'all' AS group_id, action_taken FROM valid
    UNION ALL SELECT 'known', action_taken FROM valid WHERE income IS NOT NULL
    UNION ALL SELECT 'positive', action_taken FROM valid WHERE income > 0
    UNION ALL SELECT 'missing', action_taken FROM valid WHERE income IS NULL
)
SELECT group_id, COUNT(*) AS total,
       SUM(CASE WHEN action_taken = 3 THEN 1 ELSE 0 END) AS denials,
       100.0 * SUM(CASE WHEN action_taken = 3 THEN 1 ELSE 0 END) / COUNT(*) AS denial_rate_pct
FROM groups GROUP BY group_id ORDER BY group_id;
