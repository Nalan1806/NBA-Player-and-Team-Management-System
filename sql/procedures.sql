-- ==============================================
--  NBA PLAYER AND TEAM MANAGEMENT SYSTEM
--  FILE: procedures.sql
--  Contains: Stored Procedures (with Exception Handling)
-- ==============================================

USE nba_management;

-- ==============================================
-- PROCEDURE 1: Add New Player
-- ==============================================

DELIMITER //
CREATE PROCEDURE AddNewPlayer(
  IN p_id INT,
  IN p_name VARCHAR(50),
  IN p_age INT,
  IN p_position VARCHAR(20),
  IN p_salary DECIMAL(10,2),
  IN p_team INT
)
BEGIN
  INSERT INTO PLAYER (PlayerID, Name, Age, Position, Salary, TeamID)
  VALUES (p_id, p_name, p_age, p_position, p_salary, p_team);
END //
DELIMITER ;


-- ==============================================
-- PROCEDURE 2: Update Player Performance (with Exception Handling)
-- ==============================================

DELIMITER //
CREATE PROCEDURE UpdatePlayerPerformance(
  IN p_player INT,
  IN new_points INT,
  IN new_assists INT,
  IN new_rebounds INT
)
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    SELECT '❌ Error: Unable to update player performance.' AS Message;
  END;

  START TRANSACTION;
  UPDATE PERFORMANCE
  SET Points = new_points, Assists = new_assists, Rebounds = new_rebounds
  WH
