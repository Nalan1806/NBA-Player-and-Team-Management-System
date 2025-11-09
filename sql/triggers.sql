-- ==============================================
--  NBA PLAYER AND TEAM MANAGEMENT SYSTEM
--  FILE: triggers.sql
--  Contains: Triggers for integrity, automation, and logging
-- ==============================================

USE nba_management;

-- ==============================================
-- TRIGGER 1: Prevent Team Deletion
-- ==============================================
DELIMITER //
CREATE TRIGGER prevent_team_delete
BEFORE DELETE ON TEAM
FOR EACH ROW
BEGIN
  IF EXISTS (SELECT * FROM PLAYER WHERE TeamID = OLD.TeamID) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot delete a team that still has players.';
  END IF;
END //
DELIMITER ;


-- ==============================================
-- TRIGGER 2: Reward High Scoring Players
-- ==============================================
DELIMITER //
CREATE TRIGGER reward_high_score
AFTER INSERT ON PERFORMANCE
FOR EACH ROW
BEGIN
  IF NEW.Points > 30 THEN
    UPDATE PLAYER
    SET Salary = Salary + 10000
    WHERE PlayerID = NEW.PlayerID;
  END IF;
END //
DELIMITER ;


-- ==============================================
-- TRIGGER 3: Log Match Result Updates
-- ==============================================
DELIMITER //
CREATE TRIGGER log_match_update
BEFORE UPDATE ON MATCH
FOR EACH ROW
BEGIN
  IF OLD.Result <> NEW.Result THEN
    INSERT INTO Match_Log (MatchID, OldResult, NewResult)
    VALUES (OLD.MatchID, OLD.Result, NEW.Result);
  END IF;
END //
DELIMITER ;
