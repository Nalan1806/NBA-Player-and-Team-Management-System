-- ==============================================
--  NBA PLAYER AND TEAM MANAGEMENT SYSTEM
--  FILE: sample_queries.sql
--  Purpose: Demonstration Queries for Testing & Viva
-- ==============================================

USE nba_management;

-- ==============================================
-- 1️⃣ Display all players with their team names
-- Demonstrates: INNER JOIN
-- ==============================================
SELECT P.Name AS PlayerName, P.Position, T.TeamName, T.City
FROM PLAYER P
JOIN TEAM T ON P.TeamID = T.TeamID
ORDER BY T.TeamName;


-- ==============================================
-- 2️⃣ Show top 5 players by total points scored
-- Demonstrates: JOIN + GROUP BY + ORDER BY + LIMIT
-- ==============================================
SELECT P.Name AS PlayerName, SUM(Perf.Points) AS TotalPoints
FROM PLAYER P
JOIN PERFORMANCE Perf ON P.PlayerID = Perf.PlayerID
GROUP BY P.Name
ORDER BY TotalPoints DESC
LIMIT 5;


-- ==============================================
-- 3️⃣ List average points, assists, and rebounds for each player
-- Demonstrates: Aggregate functions with ROUND()
-- ==============================================
SELECT 
  P.Name AS PlayerName,
  ROUND(AVG(Perf.Points), 2) AS AvgPoints,
  ROUND(AVG(Perf.Assists), 2) AS AvgAssists,
  ROUND(AVG(Perf.Rebounds), 2) AS AvgRebounds
FROM PLAYER P
JOIN PERFORMANCE Perf ON P.PlayerID = Perf.PlayerID
GROUP BY P.Name
ORDER BY AvgPoints DESC;


-- ==============================================
-- 4️⃣ Display team-wise total points scored by their players
-- Demonstrates: Multi-table JOIN + GROUP BY
-- ==============================================
SELECT 
  T.TeamName,
  SUM(Perf.Points) AS TotalTeamPoints
FROM TEAM T
JOIN PLAYER P ON T.TeamID = P.TeamID
JOIN PERFORMANCE Perf ON P.PlayerID = Perf.PlayerID
GROUP BY T.TeamName
ORDER BY TotalTeamPoints DESC;


-- ==============================================
-- 5️⃣ Show best performer in each match
-- Demonstrates: Subquery + GROUP BY
-- ==============================================
SELECT 
  M.MatchID,
  M.Venue,
  P.Name AS TopPlayer,
  MAX(Perf.Points) AS TopPoints
FROM PERFORMANCE Perf
JOIN PLAYER P ON Perf.PlayerID = P.PlayerID
JOIN MATCH M ON Perf.MatchID = M.MatchID
GROUP BY M.MatchID, P.Name
ORDER BY M.MatchID;


-- ==============================================
-- 6️⃣ List matches with the teams involved and results
-- Demonstrates: SELF JOIN on TEAM (Team1ID & Team2ID)
-- ==============================================
SELECT 
  M.MatchID,
  T1.TeamName AS Team1,
  T2.TeamName AS Team2,
  M.Venue,
  M.Result
FROM MATCH M
JOIN TEAM T1 ON M.Team1ID = T1.TeamID
JOIN TEAM T2 ON M.Team2ID = T2.TeamID
ORDER BY M.MatchDate;


-- ==============================================
-- 7️⃣ Use the custom function (if created) to find average player points
-- Demonstrates: User-defined function usage
-- ==============================================
SELECT 
  P.Name AS PlayerName,
  AvgPlayerPoints(P.PlayerID) AS AveragePoints
FROM PLAYER P
ORDER BY AveragePoints DESC;


-- ==============================================
-- 8️⃣ View all match result updates (from trigger log)
-- Demonstrates: Logging and trigger validation
-- ==============================================
SELECT * FROM Match_Log
ORDER BY ChangeTime DESC;


-- ==============================================
-- 9️⃣ Call procedures for demonstration
-- Demonstrates: Stored Procedure Execution
-- ==============================================
-- CALL AddNewPlayer(200, 'Test Rookie', 22, 'Guard', 1200000, 2);
-- CALL UpdatePlayerPerformance(101, 45, 7, 10);
-- CALL CalcTotalPointsCursor();
