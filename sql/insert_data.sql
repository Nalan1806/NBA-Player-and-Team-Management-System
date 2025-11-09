INSERT INTO TEAM VALUES
(1, 'Los Angeles Lakers', 'Los Angeles', 'Darvin Ham'),
(2, 'Golden State Warriors', 'San Francisco', 'Steve Kerr'),
(3, 'Boston Celtics', 'Boston', 'Joe Mazzulla'),
(4, 'Miami Heat', 'Miami', 'Erik Spoelstra'),
(5, 'Milwaukee Bucks', 'Milwaukee', 'Doc Rivers');

INSERT INTO PLAYER VALUES
-- Lakers
(101, 'LeBron James', 39, 'Forward', 5000000, 1),
(102, 'Anthony Davis', 31, 'Center', 4200000, 1),
(103, 'D\'Angelo Russell', 28, 'Guard', 3100000, 1),

-- Warriors
(104, 'Stephen Curry', 36, 'Guard', 4800000, 2),
(105, 'Klay Thompson', 35, 'Guard', 3700000, 2),
(106, 'Draymond Green', 34, 'Forward', 3500000, 2),

-- Celtics
(107, 'Jayson Tatum', 27, 'Forward', 4600000, 3),
(108, 'Jaylen Brown', 28, 'Guard', 4400000, 3),
(109, 'Kristaps Porzingis', 29, 'Center', 3800000, 3),

-- Heat
(110, 'Jimmy Butler', 35, 'Forward', 4300000, 4),
(111, 'Bam Adebayo', 28, 'Center', 4000000, 4),
(112, 'Tyler Herro', 26, 'Guard', 3100000, 4),

-- Bucks
(113, 'Giannis Antetokounmpo', 31, 'Forward', 5200000, 5),
(114, 'Damian Lillard', 35, 'Guard', 4700000, 5),
(115, 'Brook Lopez', 36, 'Center', 3500000, 5);

INSERT INTO MATCH VALUES
(201, 1, 2, '2025-01-10', 'Crypto.com Arena', 'Lakers Win'),
(202, 3, 4, '2025-01-12', 'TD Garden', 'Celtics Win'),
(203, 5, 1, '2025-01-20', 'Fiserv Forum', 'Bucks Win'),
(204, 2, 3, '2025-02-02', 'Chase Center', 'Warriors Win'),
(205, 4, 5, '2025-02-10', 'Kaseya Center', 'Heat Win'),
(206, 1, 3, '2025-03-01', 'Crypto.com Arena', 'Lakers Win'),
(207, 2, 5, '2025-03-15', 'Chase Center', 'Bucks Win');


INSERT INTO PERFORMANCE VALUES
-- Match 201: Lakers vs Warriors
(301, 101, 201, 32, 8, 9),
(302, 102, 201, 25, 5, 11),
(303, 103, 201, 18, 7, 3),
(304, 104, 201, 29, 10, 4),
(305, 105, 201, 24, 3, 2),
(306, 106, 201, 12, 6, 10),

-- Match 202: Celtics vs Heat
(307, 107, 202, 34, 5, 7),
(308, 108, 202, 27, 6, 4),
(309, 110, 202, 30, 4, 8),
(310, 111, 202, 20, 3, 12),
(311, 112, 202, 18, 7, 5),

-- Match 203: Bucks vs Lakers
(312, 113, 203, 40, 6, 10),
(313, 114, 203, 28, 8, 3),
(314, 115, 203, 15, 2, 9),
(315, 101, 203, 35, 9, 6),
(316, 102, 203, 22, 5, 10),

-- Match 204: Warriors vs Celtics
(317, 104, 204, 33, 9, 5),
(318, 105, 204, 27, 4, 3),
(319, 107, 204, 31, 7, 8),
(320, 108, 204, 29, 5, 6),

-- Match 205: Heat vs Bucks
(321, 110, 205, 38, 5, 9),
(322, 111, 205, 24, 4, 11),
(323, 113, 205, 36, 7, 13),
(324, 114, 205, 26, 10, 2),

-- Match 206: Lakers vs Celtics
(325, 101, 206, 41, 9, 7),
(326, 107, 206, 36, 6, 9),
(327, 102, 206, 28, 4, 12),
(328, 108, 206, 30, 5, 5),

-- Match 207: Warriors vs Bucks
(329, 104, 207, 31, 8, 5),
(330, 105, 207, 19, 6, 3),
(331, 113, 207, 37, 5, 14),
(332, 114, 207, 22, 7, 4);
