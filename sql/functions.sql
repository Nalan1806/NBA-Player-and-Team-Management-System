-- ==============================================
-- FILE: functions.sql
-- Purpose: Custom user-defined function
-- ==============================================

USE nba_management;

DELIMITER //
CREATE FUNCTION AvgPlayerPoints(p_id INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
  DECLARE avg_pts DECIMAL(10,2);
  SELECT AVG(Points) INTO avg_pts
  FROM PERFORMANCE
  WHERE PlayerID = p_id;
  RETURN avg_pts;
END //
DELIMITER ;

-- Test function
SELECT P.Name, AvgPlayerPoints(P.PlayerID) AS AvgPoints
FROM PLAYER P
ORDER BY AvgPoints DESC;
