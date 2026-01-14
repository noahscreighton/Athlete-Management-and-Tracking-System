DROP DATABASE IF EXISTS athletemgmtsystem;

CREATE DATABASE IF NOT EXISTS athletemgmtsystem
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_0900_ai_ci;

USE athletemgmtsystem;

-- TABLES

CREATE TABLE College (
  Col_ID          INT          NOT NULL,
  Col_name        VARCHAR(100) NOT NULL,
  Col_City        VARCHAR(100) NOT NULL,
  Col_State       VARCHAR(100) NOT NULL,
  Col_yearfounded SMALLINT     DEFAULT NULL,
  PRIMARY KEY (Col_ID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE SportsTeam (
  ST_ID         INT          NOT NULL,
  ST_name       VARCHAR(150) NOT NULL,
  ST_sport      VARCHAR(45)  NOT NULL,
  ST_division   VARCHAR(100) DEFAULT NULL,
  ST_conference VARCHAR(100) DEFAULT NULL,
  Col_ID        INT          NOT NULL,
  PRIMARY KEY (ST_ID),
  KEY idx_SportsTeam_College (Col_ID),
  CONSTRAINT fk_SportsTeam_College
    FOREIGN KEY (Col_ID) REFERENCES College (Col_ID)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE Player (
  Play_ID             INT           NOT NULL,
  Play_firstname      VARCHAR(45)   NOT NULL,
  Play_lastname       VARCHAR(45)   NOT NULL,
  Play_position       VARCHAR(45)   DEFAULT NULL,
  Play_startingStatus ENUM('Starter','Bench','Rotation') DEFAULT NULL,
  Play_year           VARCHAR(45)   DEFAULT NULL,
  Play_birthdate      DATE          DEFAULT NULL,
  Play_nationality    VARCHAR(45)   DEFAULT NULL,
  PRIMARY KEY (Play_ID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE Scholarship (
  S_ID        INT           NOT NULL,
  S_startdate DATE          DEFAULT NULL,
  S_enddate   DATE          DEFAULT NULL,
  S_value     DECIMAL(12,2) DEFAULT NULL,
  S_type      VARCHAR(45)   DEFAULT NULL,
  S_playerID  INT           DEFAULT NULL,
  S_collegeID INT           DEFAULT NULL,
  PRIMARY KEY (S_ID),
  KEY idx_Scholarship_Player  (S_playerID),
  KEY idx_Scholarship_College (S_collegeID),
  CONSTRAINT fk_Scholarship_Player
    FOREIGN KEY (S_playerID) REFERENCES Player (Play_ID)
    ON DELETE SET NULL
    ON UPDATE CASCADE,
  CONSTRAINT fk_Scholarship_College
    FOREIGN KEY (S_collegeID) REFERENCES College (Col_ID)
    ON DELETE SET NULL
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE Contract (
  contractID         INT            NOT NULL,
  contract_value     DECIMAL(12,2)  DEFAULT NULL,
  contract_startDate DATE           NOT NULL,
  contract_endDate   DATE           NOT NULL,
  contract_status    ENUM('Draft','Active','Terminated') NOT NULL,
  Play_ID            INT            NOT NULL,
  PRIMARY KEY (contractID),
  KEY idx_Contract_Player (Play_ID),
  CONSTRAINT fk_Contract_Player
    FOREIGN KEY (Play_ID) REFERENCES Player (Play_ID)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE BusinessContract (
  BC_contractID           INT           NOT NULL,
  BC_businessPartner      VARCHAR(150)  NOT NULL,
  BC_businessObligations  TEXT          DEFAULT NULL,
  BC_businessRevenueShare DECIMAL(5,2)  DEFAULT NULL,
  BC_businessStake        DECIMAL(5,2)  DEFAULT NULL,
  PRIMARY KEY (BC_contractID),
  CONSTRAINT fk_BusinessContract_Contract
    FOREIGN KEY (BC_contractID) REFERENCES Contract (contractID)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE EndorsementContract (
  EC_contractID      INT           NOT NULL,
  EC_brandName       VARCHAR(100)  NOT NULL,
  EC_productCategory VARCHAR(100)  NOT NULL,
  EC_mediaObligations TEXT         DEFAULT NULL,
  PRIMARY KEY (EC_contractID),
  CONSTRAINT fk_EndorsementContract_Contract
    FOREIGN KEY (EC_contractID) REFERENCES Contract (contractID)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE LicensingAgreements (
  LA_contractID       INT           NOT NULL,
  LA_licensingRights  TEXT          NOT NULL,
  LA_licensingRoyalty DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (LA_contractID),
  CONSTRAINT fk_LicensingAgreements_Contract
    FOREIGN KEY (LA_contractID) REFERENCES Contract (contractID)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE Game (
  Game_ID       INT           NOT NULL,
  ST_ID         INT           NOT NULL,
  Game_opponent VARCHAR(150)  NOT NULL,
  Game_result   ENUM('Win','Loss','Draw') DEFAULT NULL,
  Game_Score    VARCHAR(45)   DEFAULT NULL,
  Game_location VARCHAR(150)  DEFAULT NULL,
  Game_date     DATETIME      NOT NULL,
  PRIMARY KEY (Game_ID),
  KEY idx_Game_Team (ST_ID),
  CONSTRAINT fk_Game_SportsTeam
    FOREIGN KEY (ST_ID) REFERENCES SportsTeam (ST_ID)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE GameStatistics (
  GS_ID      INT  NOT NULL,
  Game_ID    INT  NOT NULL,
  Play_ID    INT  NOT NULL,
  GS_rating  INT  DEFAULT NULL,
  GS_minutes INT  DEFAULT NULL,
  PRIMARY KEY (GS_ID),
  KEY idx_GameStatistics_Game   (Game_ID),
  KEY idx_GameStatistics_Player (Play_ID),
  CONSTRAINT fk_GameStatistics_Game
    FOREIGN KEY (Game_ID) REFERENCES Game (Game_ID)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_GameStatistics_Player
    FOREIGN KEY (Play_ID) REFERENCES Player (Play_ID)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- DATA: College

INSERT INTO College (Col_ID, Col_name, Col_City, Col_State, Col_yearfounded) VALUES
(1,  'Brigham Young University',          'Provo',        'Utah',          1875),
(2,  'Duke University',                   'Durham',       'North Carolina',1838),
(3,  'University of Kansas',              'Lawrence',     'Kansas',        1865),
(4,  'Purdue University',                 'West Lafayette','Indiana',      1869),
(5,  'University of Alabama',             'Tuscaloosa',   'Alabama',       1831),
(6,  'University of Southern California', 'Los Angeles',  'California',    1880),
(7,  'University of Connecticut',         'Storrs',       'Connecticut',   1881),
(8,  'University of Colorado Boulder',    'Boulder',      'Colorado',      1876),
(9,  'Boise State University',            'Boise',        'Idaho',         1932),
(10, 'Oklahoma State University',         'Stillwater',   'Oklahoma',      1890),
(11, 'Virginia Tech',                     'Blacksburg',   'Virginia',      1872),
(12, 'University of Miami',               'Coral Gables', 'Florida',       1925),
(13, 'Florida State University',          'Tallahassee',  'Florida',       1851),
(14, 'Georgia Institute of Technology',   'Atlanta',      'Georgia',       1885),
(15, 'University of Texas at Austin',     'Austin',       'Texas',         1883);


-- DATA: SportsTeam

INSERT INTO SportsTeam
(ST_ID, ST_name, ST_sport, ST_division, ST_conference, Col_ID)
VALUES
(1,  'BYU Cougars Men''s Basketball',       'Basketball', 'NCAA Division I', 'Big 12',        1),
(2,  'Duke Blue Devils Men''s Basketball',  'Basketball', 'NCAA Division I', 'ACC',          2),
(3,  'Kansas Jayhawks Men''s Basketball',   'Basketball', 'NCAA Division I', 'Big 12',       3),
(4,  'Purdue Boilermakers Men''s BB',       'Basketball', 'NCAA Division I', 'Big Ten',      4),
(5,  'Alabama Crimson Tide Men''s BB',      'Basketball', 'NCAA Division I', 'SEC',          5),
(6,  'USC Trojans Women''s Basketball',     'Basketball', 'NCAA Division I', 'Big Ten',      6),
(7,  'UConn Huskies Women''s Basketball',   'Basketball', 'NCAA Division I', 'Big East',     7),
(8,  'Colorado Buffaloes Men''s BB',        'Basketball', 'NCAA Division I', 'Big 12',       8),
(9,  'Boise State Broncos Men''s BB',       'Basketball', 'NCAA Division I', 'Mountain West',9),
(10, 'Oklahoma State Cowboys Men''s BB',    'Basketball', 'NCAA Division I', 'Big 12',       10),
(11, 'Texas Longhorns Men''s Basketball',   'Basketball', 'NCAA Division I', 'SEC',          15),
(12, 'Miami Hurricanes Men''s Basketball',  'Basketball', 'NCAA Division I', 'ACC',          12),
(13, 'BYU Cougars Football',                'Football',   'NCAA Division I FBS', 'Big 12',   1),
(14, 'Colorado Buffaloes Football',         'Football',   'NCAA Division I FBS', 'Big 12',   8),
(15, 'Boise State Broncos Football',        'Football',   'NCAA Division I FBS', 'Mountain West',9),
(16, 'Oklahoma State Cowboys Football',     'Football',   'NCAA Division I FBS', 'Big 12',   10),
(17, 'Virginia Tech Hokies Football',       'Football',   'NCAA Division I FBS', 'ACC',      11),
(18, 'Miami Hurricanes Football',           'Football',   'NCAA Division I FBS', 'ACC',      12),
(19, 'Florida State Seminoles Football',    'Football',   'NCAA Division I FBS', 'ACC',      13),
(20, 'Georgia Tech Yellow Jackets FB',      'Football',   'NCAA Division I FBS', 'ACC',      14),
(21, 'Alabama Crimson Tide Football',       'Football',   'NCAA Division I FBS', 'SEC',      5),
(22, 'Texas Longhorns Football',            'Football',   'NCAA Division I FBS', 'SEC',      15),
(23, 'Duke Blue Devils Football',           'Football',   'NCAA Division I FBS', 'ACC',      2),
(24, 'UConn Huskies Football',              'Football',   'NCAA Division I FBS', 'Independent',7);


-- DATA: Player

INSERT INTO Player
(Play_ID, Play_firstname, Play_lastname, Play_position,
 Play_startingStatus, Play_year, Play_birthdate, Play_nationality)
VALUES
(1,  'Jaylen',    'Porter',     'PG',  'Starter',  'Senior',   '2003-11-12', 'USA'),
(2,  'Malik',     'Hendrix',    'SG',  'Starter',  'Junior',   '2004-03-08', 'USA'),
(3,  'Adrian',    'Coleman',    'SF',  'Starter',  'Sophomore','2005-06-21', 'USA'),
(4,  'Noah',      'Rivers',     'PF',  'Starter',  'Senior',   '2003-09-30', 'USA'),
(5,  'Caleb',     'Santiago',   'C',   'Starter',  'Junior',   '2004-02-19', 'Puerto Rico'),
(6,  'Ethan',     'McKnight',   'PG',  'Bench',    'Freshman', '2006-12-04', 'USA'),
(7,  'Jordan',    'Reeves',     'SG',  'Rotation', 'Sophomore','2005-08-17', 'USA'),
(8,  'Marcus',    'Hollis',     'PG',  'Starter',  'Senior',   '2003-10-05', 'USA'),
(9,  'Tyree',     'Lawson',     'SG',  'Starter',  'Senior',   '2003-07-23', 'USA'),
(10, 'Damien',    'Fox',        'SF',  'Rotation', 'Junior',   '2004-05-02', 'USA'),
(11, 'Micah',     'Dunbar',     'PF',  'Starter',  'Graduate', '2002-01-14', 'USA'),
(12, 'Logan',     'Carville',   'C',   'Rotation', 'Sophomore','2005-04-27', 'Canada'),
(13, 'Kameron',   'Blake',      'PG',  'Starter',  'Junior',   '2004-09-09', 'USA'),
(14, 'Isaiah',    'Rowe',       'SG',  'Bench',    'Freshman', '2006-11-30', 'USA'),
(15, 'Jalen',     'Osei',       'SF',  'Starter',  'Junior',   '2004-01-22', 'USA'),
(16, 'Terrence',  'Mbaye',      'PF',  'Rotation', 'Sophomore','2005-03-19', 'Senegal'),
(17, 'Victor',    'Alejo',      'C',   'Bench',    'Freshman', '2007-02-08', 'Spain'),
(18, 'Cole',      'Rasmussen',  'PG',  'Rotation', 'Senior',   '2003-06-03', 'USA'),
(19, 'Aiden',     'MacAllister','SG',  'Starter',  'Sophomore','2005-01-11', 'USA'),
(20, 'Bryce',     'Lang',       'SF',  'Rotation', 'Junior',   '2004-10-18', 'USA'),
(21, 'Drew',      'Chambers',   'PG',  'Starter',  'Senior',   '2003-09-02', 'USA'),
(22, 'Kelvin',    'Okafor',     'SG',  'Starter',  'Junior',   '2004-07-15', 'Nigeria'),
(23, 'Miles',     'Jennings',   'SF',  'Starter',  'Senior',   '2003-04-09', 'USA'),
(24, 'Owen',      'LeClair',    'PF',  'Rotation', 'Sophomore','2005-12-29', 'Canada'),
(25, 'Trent',     'Marshall',   'C',   'Starter',  'Senior',   '2003-02-24', 'USA'),
(26, 'Ryan',      'Patel',      'PG',  'Bench',    'Freshman', '2007-01-05', 'USA'),
(27, 'Xavier',    'Hayward',    'SG',  'Rotation', 'Sophomore','2005-10-07', 'USA'),
(28, 'Levi',      'Harrington', 'SF',  'Bench',    'Freshman', '2006-09-26', 'USA'),
(29, 'Carter',    'Nguyen',     'PF',  'Rotation', 'Junior',   '2004-06-30', 'USA'),
(30, 'Bruno',     'Santos',     'C',   'Bench',    'Graduate', '2002-08-13', 'Brazil'),
(31, 'Malik',     'Douglas',    'QB',  'Starter',  'Junior',   '2004-05-28', 'USA'),
(32, 'Tyrell',    'Graves',     'RB',  'Starter',  'Senior',   '2003-03-16', 'USA'),
(33, 'Jace',      'Hollander',  'WR',  'Starter',  'Sophomore','2005-09-21', 'USA'),
(34, 'Dominic',   'Floyd',      'WR',  'Bench',    'Freshman', '2006-10-10', 'USA'),
(35, 'Eli',       'Sanders',    'TE',  'Rotation', 'Junior',   '2004-02-01', 'USA'),
(36, 'Kendrick',  'Morris',     'OT',  'Starter',  'Senior',   '2003-07-07', 'USA'),
(37, 'Logan',     'Fitz',       'OG',  'Starter',  'Junior',   '2004-11-03', 'USA'),
(38, 'Andre',     'Bates',      'C',   'Starter',  'Senior',   '2003-01-27', 'USA'),
(39, 'Simeon',    'Clark',      'DE',  'Starter',  'Junior',   '2004-06-09', 'USA'),
(40, 'Rashad',    'Wilkes',     'LB',  'Starter',  'Senior',   '2003-10-01', 'USA'),
(41, 'Hunter',    'McGill',     'CB',  'Starter',  'Junior',   '2004-04-25', 'USA'),
(42, 'Darius',    'Knight',     'S',   'Rotation', 'Sophomore','2005-12-02', 'USA'),
(43, 'Isaac',     'Boudreaux',  'QB',  'Bench',    'Freshman', '2006-09-05', 'USA'),
(44, 'Noel',      'Serrano',    'RB',  'Rotation', 'Sophomore','2005-03-12', 'USA'),
(45, 'Preston',   'Yates',      'WR',  'Starter',  'Senior',   '2003-08-30', 'USA'),
(46, 'Jalen',     'Torrence',   'WR',  'Rotation', 'Junior',   '2004-09-18', 'USA'),
(47, 'Cole',      'Zimmer',     'TE',  'Bench',    'Freshman', '2006-11-19', 'USA'),
(48, 'Mason',     'Griffey',    'OT',  'Starter',  'Senior',   '2003-05-03', 'USA'),
(49, 'Owen',      'Hughes',     'OG',  'Rotation', 'Junior',   '2004-01-29', 'USA'),
(50, 'Khalil',    'Rashidi',    'DE',  'Rotation', 'Sophomore','2005-07-08', 'USA'),
(51, 'Bryson',    'Dupree',     'LB',  'Starter',  'Senior',   '2003-04-14', 'USA'),
(52, 'Camden',    'Price',      'CB',  'Rotation', 'Junior',   '2004-10-22', 'USA'),
(53, 'Javon',     'Taylor',     'S',   'Bench',    'Freshman', '2007-01-20', 'USA'),
(54, 'Luca',      'Russo',      'QB',  'Starter',  'Sophomore','2005-02-05', 'USA'),
(55, 'Diego',     'Morales',    'RB',  'Starter',  'Junior',   '2004-03-30', 'Mexico'),
(56, 'Tyson',     'Garrett',    'WR',  'Starter',  'Sophomore','2005-06-15', 'USA'),
(57, 'Reid',      'Hampton',    'LB',  'Rotation', 'Junior',   '2004-12-07', 'USA'),
(58, 'Alec',      'Crawford',   'DE',  'Bench',    'Freshman', '2007-03-01', 'USA'),
(59, 'Grayson',   'McCallister','CB',  'Starter',  'Senior',   '2003-09-11', 'USA'),
(60, 'Keenan',    'Brooks',     'S',   'Starter',  'Senior',   '2003-01-09', 'USA');


-- DATA: Scholarship

INSERT INTO Scholarship
(S_ID, S_startdate, S_enddate, S_value, S_type, S_playerID, S_collegeID)
VALUES
(1,  '2023-08-01', '2027-05-31', 65000.00, 'Full Athletic', 1,  1),
(2,  '2023-08-01', '2027-05-31', 65000.00, 'Full Athletic', 2,  2),
(3,  '2022-08-01', '2026-05-31', 65000.00, 'Full Athletic', 3,  5),
(4,  '2022-08-01', '2026-05-31', 65000.00, 'Full Athletic', 4,  3),
(5,  '2022-08-01', '2026-05-31', 65000.00, 'Full Athletic', 5,  4),
(6,  '2021-08-01', '2025-05-31', 65000.00, 'Full Athletic', 6,  4),
(7,  '2021-08-01', '2025-05-31', 65000.00, 'Full Athletic', 7,  8),
(8,  '2023-08-01', '2027-05-31', 65000.00, 'Full Athletic', 8,  6),
(9,  '2021-08-01', '2025-05-31', 65000.00, 'Full Athletic', 9,  7),
(10, '2020-08-01', '2024-05-31', 65000.00, 'Full Athletic', 10, 3),
(11, '2020-08-01', '2024-05-31', 65000.00, 'Full Athletic', 11, 2),
(12, '2021-08-01', '2025-05-31', 65000.00, 'Full Athletic', 12, 9),
(13, '2022-08-01', '2026-05-31', 65000.00, 'Full Athletic', 31, 13),
(14, '2022-08-01', '2026-05-31', 65000.00, 'Full Athletic', 32, 13),
(15, '2023-08-01', '2027-05-31', 65000.00, 'Full Athletic', 33, 15),
(16, '2023-08-01', '2027-05-31', 65000.00, 'Full Athletic', 34, 14),
(17, '2022-08-01', '2026-05-31', 65000.00, 'Full Athletic', 35, 11),
(18, '2021-08-01', '2025-05-31', 65000.00, 'Full Athletic', 36, 11),
(19, '2021-08-01', '2025-05-31', 65000.00, 'Full Athletic', 37, 10),
(20, '2021-08-01', '2025-05-31', 65000.00, 'Full Athletic', 38, 10),
(21, '2022-08-01', '2026-05-31', 65000.00, 'Full Athletic', 39, 12),
(22, '2022-08-01', '2026-05-31', 65000.00, 'Full Athletic', 40, 12),
(23, '2023-08-01', '2027-05-31', 65000.00, 'Full Athletic', 41, 14),
(24, '2023-08-01', '2027-05-31', 65000.00, 'Full Athletic', 42, 15),
(25, '2023-08-01', '2027-05-31', 65000.00, 'Full Athletic', 54, 15);


-- DATA: Contract

INSERT INTO Contract
(contractID, Play_ID, contract_value, contract_startDate, contract_endDate, contract_status)
VALUES
(1,  1,  500000.00, '2025-07-01', '2027-06-30', 'Active'),
(2,  2,  350000.00, '2024-08-01', '2026-07-31', 'Active'),
(3,  3,  250000.00, '2024-01-01', '2026-12-31', 'Active'),
(4,  4,  450000.00, '2025-09-01', '2028-08-31', 'Active'),
(5,  5,  600000.00, '2025-01-01', '2029-12-31', 'Active'),
(6,  6,  200000.00, '2023-03-01', '2025-12-31', 'Terminated'),
(7,  7,  300000.00, '2024-05-01', '2027-04-30', 'Active'),
(8,  8,  150000.00, '2024-09-01', '2026-08-31', 'Active'),
(9,  9,  175000.00, '2023-10-01', '2025-09-30', 'Terminated'),
(10, 10, 225000.00, '2024-02-01', '2027-01-31', 'Active'),
(11, 11, 750000.00, '2025-07-01', '2029-06-30', 'Active'),
(12, 12, 400000.00, '2024-09-01', '2028-08-31', 'Active'),
(13, 13, 320000.00, '2023-11-01', '2027-10-31', 'Active'),
(14, 14, 280000.00, '2024-03-01', '2027-02-28', 'Active'),
(15, 15, 500000.00, '2024-06-01', '2028-05-31', 'Active'),
(16, 16, 420000.00, '2023-08-01', '2026-07-31', 'Active'),
(17, 17, 900000.00, '2025-01-01', '2030-12-31', 'Active'),
(18, 18, 150000.00, '2023-01-01', '2025-12-31', 'Terminated'),
(19, 19, 180000.00, '2024-04-01', '2026-03-31', 'Active'),
(20, 20, 210000.00, '2024-09-01', '2027-08-31', 'Active'),
(21, 31, 650000.00, '2024-07-01', '2029-06-30', 'Active'),
(22, 32, 550000.00, '2023-07-01', '2027-06-30', 'Active'),
(23, 33, 375000.00, '2024-07-01', '2027-06-30', 'Active'),
(24, 34, 290000.00, '2024-08-01', '2027-07-31', 'Active'),
(25, 35, 330000.00, '2023-09-01', '2026-08-31', 'Active'),
(26, 36, 200000.00, '2024-01-01', '2026-12-31', 'Active'),
(27, 37, 220000.00, '2024-02-01', '2027-01-31', 'Active'),
(28, 38, 260000.00, '2023-10-01', '2026-09-30', 'Active'),
(29, 39, 300000.00, '2024-05-01', '2027-04-30', 'Active'),
(30, 40, 275000.00, '2024-09-01', '2028-08-31', 'Active');


-- DATA: BusinessContract

INSERT INTO BusinessContract
(BC_contractID, BC_businessPartner, BC_businessObligations, BC_businessRevenueShare, BC_businessStake)
VALUES
(1,  'Nike, Inc.',
 'Co-branded NIL campaigns and player-branded apparel in online store.',
 12.50, 0.00),
(2,  'Adidas AG',
 'Practice apparel line and training content series with selected athletes.',
 10.00, 0.00),
(3,  'Under Armour, Inc.',
 'Strength and conditioning content plus micro-influencer campaigns.',
  8.00, 0.00),
(4,  'Gatorade (PepsiCo)',
 'Hydration station branding, social promotions, and summer camp events.',
  7.50, 0.00),
(5,  'Fanatics, Inc.',
 'Replica jerseys and merchandise with revenue sharing per unit sold.',
  6.00, 0.00),
(6,  'EA Sports',
 'Use of NIL in a college sports video game with royalty-based payments.',
  5.00, 0.00),
(7,  'Top Shot Media',
 'Short-form highlight licensing across social and streaming platforms.',
  4.50, 0.00),
(8,  'Prime Campus',
 'On-campus pop-up shops and activations around home games.',
  4.00, 0.00),
(9,  'ArenaVision',
 'In-arena LED board takeovers with select athletes featured.',
  3.50, 0.00),
(10, 'CollegeFit Nutrition',
 'Branded recovery shakes featured in athlete lifestyle content.',
  3.00, 0.00);


-- DATA: EndorsementContract

INSERT INTO EndorsementContract
(EC_contractID, EC_brandName, EC_productCategory, EC_mediaObligations)
VALUES
(11, 'Nike',        'Basketball Footwear',
 'Athlete appears in shoe launch photoshoots and posts monthly on social media.'),
(12, 'Adidas',      'Training Apparel',
 'Athlete wears gear in workout videos and tags brand after each home game.'),
(13, 'Under Armour','Compression Gear',
 'Athlete features product in pre-game tunnel walk content and Q&A sessions.'),
(14, 'Beats',       'Headphones',
 'Athlete uses headphones in pre-game content and playlist promotions.'),
(15, 'Gatorade',    'Sports Drink',
 'Locker room content, sideline bottle branding, and offseason camp demos.'),
(16, 'Dr Pepper',   'Soft Drink',
 'TV and digital ads around conference championship weekend.'),
(17, 'Jordan Brand','Lifestyle Apparel',
 'Streetwear photo campaigns and NIL capsule drops.'),
(18, 'Fanatics',    'Fan Gear',
 'Limited-run player tees and hoodies with signed-giveaway livestreams.'),
(19, 'Chipotle',    'Restaurant',
 'Custom bowl promotion and campus store meet-and-greet.'),
(20, 'Ruffles',     'Snacks',
 'March tournament snack tie-ins and social stories.'),
(21, 'Apple',       'Wearables',
 'Apple Watch training metrics featured in NIL video series.'),
(22, 'Amazon',      'Online Retail',
 'Athlete-curated game-day storefront and Amazon Live sessions.'),
(23, 'Spotify',     'Music Streaming',
 'Game-day playlist series and locker-room features.'),
(24, 'Bose',        'Audio Equipment',
 'Behind-the-scenes audio diary campaign.'),
(25, 'New Era',     'Headwear',
 'Sideline cap promotion and autograph signing events.');



-- DATA: LicensingAgreements

INSERT INTO LicensingAgreements
(LA_contractID, LA_licensingRights, LA_licensingRoyalty)
VALUES
(26, 'Use of player name and number on officially licensed jerseys.', 8.00),
(27, 'Digital likeness rights for mobile and console sports games.',   7.00),
(28, 'Athlete logo and monogram on limited-edition footwear.',        6.50),
(29, 'Posters, wall art, and framed photo prints sold online.',       5.25),
(30, 'Use of silhouette and nickname in social and arena campaigns.', 4.75);


-- DATA: Game

INSERT INTO Game
(Game_ID, ST_ID, Game_opponent, Game_result, Game_Score, Game_location, Game_date)
VALUES
(1,  1,  'Gonzaga',              'Win',  '82-76', 'Provo, UT',         '2025-11-12 19:00:00'),
(2,  2,  'North Carolina',       'Win',  '77-72', 'Durham, NC',        '2026-01-15 20:00:00'),
(3,  3,  'Houston',              'Loss', '68-74', 'Lawrence, KS',      '2026-01-20 18:30:00'),
(4,  4,  'Michigan State',       'Win',  '88-80', 'West Lafayette, IN','2026-01-22 19:00:00'),
(5,  5,  'Kentucky',             'Loss', '71-79', 'Lexington, KY',     '2026-02-01 20:00:00'),
(6,  6,  'Iowa',                 'Win',  '92-84', 'Los Angeles, CA',   '2026-01-25 17:00:00'),
(7,  7,  'Villanova',            'Win',  '79-73', 'Storrs, CT',        '2026-02-05 19:30:00'),
(8,  8,  'Arizona',              'Win',  '83-78', 'Boulder, CO',       '2025-12-10 19:00:00'),
(9,  9,  'San Diego State',      'Loss', '65-70', 'Boise, ID',         '2026-01-18 18:00:00'),
(10, 10, 'Baylor',               'Win',  '81-77', 'Stillwater, OK',    '2026-02-08 19:00:00'),
(11, 11, 'Texas A&M',            'Win',  '86-82', 'Austin, TX',        '2026-01-30 19:30:00'),
(12, 12, 'Virginia',             'Loss', '70-74', 'Coral Gables, FL',  '2026-01-19 18:00:00'),
(13, 13, 'Utah',                 'Win',  '31-24', 'Provo, UT',         '2025-09-05 19:30:00'),
(14, 14, 'Oklahoma',             'Loss', '24-35', 'Boulder, CO',       '2025-10-10 20:00:00'),
(15, 15, 'Fresno State',         'Win',  '38-31', 'Boise, ID',         '2025-10-18 16:00:00'),
(16, 16, 'Texas Tech',           'Win',  '34-28', 'Stillwater, OK',    '2025-10-25 15:30:00'),
(17, 17, 'Florida State',        'Loss', '21-27', 'Blacksburg, VA',    '2025-11-01 15:30:00'),
(18, 18, 'Clemson',              'Win',  '28-24', 'Miami, FL',         '2025-10-04 19:30:00'),
(19, 19, 'Miami',                'Loss', '20-24', 'Tallahassee, FL',   '2025-11-15 20:00:00'),
(20, 20, 'North Carolina',       'Win',  '35-31', 'Atlanta, GA',       '2025-09-28 19:00:00'),
(21, 21, 'Georgia',              'Loss', '17-30', 'Tuscaloosa, AL',    '2025-10-11 15:30:00'),
(22, 22, 'Oklahoma',             'Win',  '38-34', 'Dallas, TX',        '2025-10-18 15:30:00'),
(23, 23, 'Wake Forest',          'Win',  '28-14', 'Durham, NC',        '2025-09-12 19:00:00'),
(24, 24, 'Army',                 'Win',  '24-17', 'East Hartford, CT', '2025-09-06 13:00:00'),
(25, 18, 'Virginia Tech',        'Win',  '31-21', 'Blacksburg, VA',    '2026-09-20 19:00:00');


-- DATA: GameStatistics

INSERT INTO GameStatistics
(GS_ID, Game_ID, Play_ID, GS_rating, GS_minutes)
VALUES
(1,  1, 1,  92, 34),
(2,  1, 2,  87, 32),
(3,  2, 8,  89, 33),
(4,  2, 9,  85, 31),
(5,  3, 3,  84, 30),
(6,  3, 4,  82, 29),
(7,  4, 5,  90, 31),
(8,  4, 12, 86, 28),
(9,  5, 11, 83, 30),
(10, 6, 9,  91, 35),
(11, 6, 15, 88, 33),
(12, 7, 23, 90, 34),
(13, 8, 13, 85, 32),
(14, 9, 24, 80, 27),
(15,10,19, 88, 33),
(16,11,21, 89, 34),
(17,11,22, 87, 32),
(18,12,30, 78, 18),
(19,13,31, 88, 60),
(20,13,32, 86, 55),
(21,14,54, 81, 60),
(22,14,56, 83, 54),
(23,15,55, 90, 58),
(24,16,43, 84, 58),
(25,17,39, 82, 60),
(26,17,40, 84, 60),
(27,18,51, 86, 60),
(28,18,52, 80, 55),
(29,19,59, 88, 60),
(30,19,60, 89, 60),
(31,20,57, 83, 57),
(32,21,41, 85, 60),
(33,21,42, 79, 50),
(34,22,54, 87, 60),
(35,22,44, 82, 48),
(36,23,33, 81, 60),
(37,24,53, 78, 56),
(38,25,53, 80, 59),
(39,25,58, 77, 40),
(40, 1, 6,  76, 16),
(41, 2, 7,  79, 22),
(42, 3, 10, 75, 20),
(43, 4, 18, 80, 24),
(44, 5, 20, 73, 18),
(45, 6, 16, 82, 21),
(46, 7, 25, 85, 29),
(47, 8, 26, 70, 15),
(48, 9, 27, 72, 17),
(49,10, 28, 71, 14),
(50,11, 29, 74, 16),
(51,12, 14, 76, 19),
(52, 2, 17, 78, 18),
(53, 3, 22, 77, 21),
(54, 4, 1,  93, 36),
(55, 5, 2,  88, 33),
(56, 6, 3,  86, 31),
(57, 7, 4,  84, 30),
(58, 8, 5,  87, 32),
(59, 9, 8,  82, 29),
(60,10, 9,  83, 30);


-- PARAMETERIZED STORED PROCEDURES (3)

DELIMITER $$

/* 
Business Justification:
Retrieve all active scholarships for a specific college to manage scholarship allocation 
and ensure compliance with athletic department budgets.
*/
CREATE PROCEDURE GetActiveScholarshipsByCollege (
    IN p_collegeID INT
)
BEGIN
    -- This procedure returns all scholarships that are still active for a specified college,
    -- allowing the athletic department to monitor current commitments and ensure budget compliance.
    SELECT
        S_ID,
        S_startdate,
        S_enddate,
        S_value,
        S_type
    FROM Scholarship
    WHERE
        S_collegeID = p_collegeID
        AND S_enddate >= CURDATE();
END$$


/* 
Business Justification:
Retrieve player performance statistics for a specific athlete across all games to track 
performance trends and make informed decisions for player development and roster management.
*/
CREATE PROCEDURE GetPlayerGameStatistics (
    IN p_playerID INT
)
BEGIN
    -- This procedure provides game-by-game performance metrics for a given athlete,
    -- helping coaches and analysts evaluate trends, workload, and overall player impact.
    SELECT
        gs.GS_ID,
        g.Game_date,
        g.Game_opponent,
        g.Game_result,
        gs.GS_rating,
        gs.GS_minutes
    FROM GameStatistics gs
    INNER JOIN Game g 
        ON gs.Game_ID = g.Game_ID
    WHERE
        gs.Play_ID = p_playerID
    ORDER BY
        g.Game_date DESC;
END$$


/* 
Business Justification:
Retrieve all active contracts by type (Business, Endorsement, or Licensing) to facilitate 
contract portfolio analysis and revenue optimization planning.
*/
CREATE PROCEDURE GetActiveContractsByType (
    IN p_contractType VARCHAR(20)
)
BEGIN
    -- This procedure returns all active contracts of a specified type, enabling NIL managers
    -- to analyze the current contract portfolio and plan revenue and risk across categories.
    SELECT
        c.contractID,
        c.contract_value,
        c.contract_startDate,
        c.contract_endDate,
        c.contract_status
    FROM Contract c
    WHERE
        c.contract_status = 'Active'
        AND (
            (p_contractType = 'Business' AND EXISTS (
                SELECT 1 
                FROM BusinessContract bc 
                WHERE bc.BC_contractID = c.contractID
            ))
            OR (p_contractType = 'Endorsement' AND EXISTS (
                SELECT 1 
                FROM EndorsementContract ec 
                WHERE ec.EC_contractID = c.contractID
            ))
            OR (p_contractType = 'Licensing' AND EXISTS (
                SELECT 1 
                FROM LicensingAgreements la 
                WHERE la.LA_contractID = c.contractID
            ))
        );
END$$


-- STORED PROCEDURES FOR THE 10 FIXED SELECT QUERIES

CREATE PROCEDURE sp_BusinessPartnerContractSummary()
BEGIN
    -- Business Justification:
    -- Summarizes active business contracts by partner, showing total and average contract values.
    -- This helps NIL managers identify which partners contribute the most revenue and where to deepen relationships.
    SELECT 
        bc.BC_businessPartner AS Business_Partner,
        COUNT(bc.BC_contractID) AS Num_Contracts,
        CONCAT('$', FORMAT(SUM(c.contract_value), 2)) AS Total_Contract_Value,
        CONCAT('$', FORMAT(AVG(c.contract_value), 2)) AS Avg_Contract_Value
    FROM BusinessContract bc
    JOIN Contract c 
        ON bc.BC_contractID = c.contractID
    WHERE c.contract_status = 'Active'
    GROUP BY bc.BC_businessPartner
    ORDER BY SUM(c.contract_value) DESC;
END$$


CREATE PROCEDURE sp_CollegeScholarshipSummary()
BEGIN
    -- Business Justification:
    -- Provides a summary of scholarship counts and total/average scholarship investments by college.
    -- This supports financial planning and ensures equitable allocation of scholarship resources across institutions.
    SELECT
        col.Col_name AS College_Name,
        COUNT(DISTINCT s.S_ID) AS Num_Scholarships,
        COUNT(DISTINCT s.S_playerID) AS Num_Players_On_Scholarship,
        CONCAT('$', FORMAT(SUM(s.S_value), 2)) AS Total_Scholarship_Value,
        CASE 
            WHEN COUNT(DISTINCT s.S_playerID) = 0 THEN NULL
            ELSE CONCAT(
                '$',
                FORMAT(
                    SUM(s.S_value) / COUNT(DISTINCT s.S_playerID),
                    2
                )
            )
        END AS Avg_Scholarship_Value_Per_Player
    FROM Scholarship s
    JOIN College col 
        ON s.S_collegeID = col.Col_ID
    GROUP BY col.Col_ID, col.Col_name
    ORDER BY SUM(s.S_value) DESC;
END$$


CREATE PROCEDURE sp_TeamPerformanceSummary()
BEGIN
    -- Business Justification:
    -- Aggregates game outcomes and average player ratings by team.
    -- This helps coaches and analysts evaluate team performance across the season at a glance.
    SELECT
        st.ST_name       AS Team_Name,
        st.ST_sport      AS Sport,
        st.ST_conference AS Conference,
        COUNT(DISTINCT g.Game_ID) AS Games_Played,
        SUM(CASE WHEN g.Game_result = 'Win'  THEN 1 ELSE 0 END) AS Wins,
        SUM(CASE WHEN g.Game_result = 'Loss' THEN 1 ELSE 0 END) AS Losses,
        AVG(gs.GS_rating) AS Avg_Player_Rating_In_Games
    FROM SportsTeam st
    JOIN Game g 
        ON st.ST_ID = g.ST_ID
    JOIN GameStatistics gs 
        ON g.Game_ID = gs.Game_ID
    GROUP BY st.ST_ID, st.ST_name, st.ST_sport, st.ST_conference
    ORDER BY Wins DESC, Avg_Player_Rating_In_Games DESC;
END$$


CREATE PROCEDURE sp_ContractTypeStatusSummary()
BEGIN
    -- Business Justification:
    -- Breaks down contracts by subtype (Business, Endorsement, Licensing, Generic) and status.
    -- This view is useful for monitoring contract pipelines, risk exposure, and balance across contract types.
    SELECT
        CASE 
            WHEN bc.BC_contractID IS NOT NULL THEN 'Business'
            WHEN ec.EC_contractID IS NOT NULL THEN 'Endorsement'
            WHEN la.LA_contractID IS NOT NULL THEN 'Licensing'
            ELSE 'Generic'
        END AS Contract_Type,
        c.contract_status AS Contract_Status,
        COUNT(*) AS Num_Contracts,
        CONCAT('$', FORMAT(SUM(c.contract_value), 2)) AS Total_Contract_Value,
        CONCAT('$', FORMAT(AVG(c.contract_value), 2)) AS Avg_Contract_Value
    FROM Contract c
    LEFT JOIN BusinessContract bc 
        ON c.contractID = bc.BC_contractID
    LEFT JOIN EndorsementContract ec 
        ON c.contractID = ec.EC_contractID
    LEFT JOIN LicensingAgreements la 
        ON c.contractID = la.LA_contractID
    GROUP BY Contract_Type, c.contract_status
    ORDER BY Contract_Type, c.contract_status;
END$$


CREATE PROCEDURE sp_PlayerYearPerformanceSummary()
BEGIN
    -- Business Justification:
    -- Shows how players perform on average by their academic year (e.g., Freshman, Sophomore).
    -- This supports long-term roster planning and understanding how experience correlates with performance.
    SELECT
        p.Play_year AS Player_Year,
        COUNT(DISTINCT p.Play_ID) AS Num_Players,
        AVG(gs.GS_rating) AS Avg_Rating,
        AVG(gs.GS_minutes) AS Avg_Minutes
    FROM Player p
    JOIN GameStatistics gs 
        ON p.Play_ID = gs.Play_ID
    GROUP BY p.Play_year
    ORDER BY Avg_Rating DESC;
END$$


CREATE PROCEDURE sp_EfficientHighImpactPlayers()
BEGIN
    -- Business Justification:
    -- Identifies players who achieve high ratings while playing relatively few minutes.
    -- This helps coaches find underutilized talent and optimize rotations.
    SELECT
        p.Play_ID AS Player_ID,
        CONCAT(p.Play_firstname, ' ', p.Play_lastname) AS Player_Name,
        p.Play_position AS Position,
        p.Play_year AS Player_Year,
        AVG(gs.GS_rating) AS Avg_Rating,
        AVG(gs.GS_minutes) AS Avg_Minutes,
        COUNT(gs.Game_ID) AS Games_Played
    FROM Player p
    JOIN GameStatistics gs 
        ON p.Play_ID = gs.Play_ID
    GROUP BY
        p.Play_ID, p.Play_firstname, p.Play_lastname,
        p.Play_position, p.Play_year
    HAVING
        COUNT(gs.Game_ID) >= 1
        AND AVG(gs.GS_rating) >= 80
        AND AVG(gs.GS_minutes) <= 25
    ORDER BY Avg_Rating DESC, Avg_Minutes ASC;
END$$


CREATE PROCEDURE sp_SportConferencePerformanceSummary()
BEGIN
    -- Business Justification:
    -- Aggregates outcomes and average ratings at the sport + conference level.
    -- This is useful for benchmarking program performance against peers in the same competitive environment.
    SELECT
        st.ST_sport      AS Sport,
        st.ST_conference AS Conference,
        COUNT(DISTINCT g.Game_ID) AS Games_Played,
        AVG(gs.GS_rating) AS Avg_Player_Rating,
        SUM(CASE WHEN g.Game_result = 'Win'  THEN 1 ELSE 0 END) AS Wins,
        SUM(CASE WHEN g.Game_result = 'Loss' THEN 1 ELSE 0 END) AS Losses
    FROM SportsTeam st
    JOIN Game g 
        ON st.ST_ID = g.ST_ID
    JOIN GameStatistics gs 
        ON g.Game_ID = gs.Game_ID
    GROUP BY st.ST_sport, st.ST_conference
    ORDER BY st.ST_sport, Avg_Player_Rating DESC;
END$$


CREATE PROCEDURE sp_CollegeScholarshipEfficiency()
BEGIN
    -- Business Justification:
    -- Calculates how much player performance (ratings) each college gets per scholarship dollar invested.
    -- This supports ROI-style evaluations of scholarship strategies by institution.
    SELECT
        col.Col_name AS College_Name,
        COUNT(DISTINCT s.S_ID) AS Num_Scholarships,
        CONCAT('$', FORMAT(SUM(s.S_value), 2)) AS Total_Scholarship_Value,
        AVG(gs.GS_rating) AS Avg_Player_Rating,
        CASE
            WHEN SUM(s.S_value) = 0 THEN NULL
            ELSE ROUND(AVG(gs.GS_rating) / SUM(s.S_value), 6)
        END AS Rating_Per_Dollar
    FROM Scholarship s
    JOIN College col 
        ON s.S_collegeID = col.Col_ID
    JOIN Player p 
        ON s.S_playerID = p.Play_ID
    JOIN GameStatistics gs 
        ON p.Play_ID = gs.Play_ID
    GROUP BY col.Col_ID, col.Col_name
    ORDER BY Rating_Per_Dollar DESC;
END$$


CREATE PROCEDURE sp_CollegeStarPlayersSummary()
BEGIN
    -- Business Justification:
    -- Counts star players (with high average ratings) per college and shows overall average rating.
    -- This helps identify which programs produce or attract the highest number of top performers.
    SELECT
        col.Col_name AS College_Name,
        COUNT(DISTINCT p.Play_ID) AS Num_Players_With_Stats,
        SUM(CASE WHEN avg_stats.Avg_Rating >= 85 THEN 1 ELSE 0 END) AS Num_Star_Players,
        AVG(avg_stats.Avg_Rating) AS Avg_Rating_All_Players
    FROM College col
    JOIN Scholarship s 
        ON col.Col_ID = s.S_collegeID
    JOIN Player p 
        ON s.S_playerID = p.Play_ID
    JOIN (
        SELECT
            gs.Play_ID,
            AVG(gs.GS_rating) AS Avg_Rating
        FROM GameStatistics gs
        GROUP BY gs.Play_ID
    ) AS avg_stats 
        ON p.Play_ID = avg_stats.Play_ID
    GROUP BY col.Col_ID, col.Col_name
    ORDER BY Num_Star_Players DESC, Avg_Rating_All_Players DESC;
END$$


CREATE PROCEDURE sp_ActiveContractsExpiringSoon()
BEGIN
    -- Business Justification:
    -- Lists active contracts that are set to expire in the next ~18 months.
    -- This helps contract managers prepare renewal strategies and identify upcoming negotiation priorities.
    SELECT
        c.contractID AS Contract_ID,
        c.contract_status AS Contract_Status,
        c.contract_startDate AS Contract_Start_Date,
        c.contract_endDate AS Contract_End_Date,
        CONCAT('$', FORMAT(c.contract_value, 2)) AS Contract_Value,
        DATEDIFF(c.contract_endDate, CURDATE()) AS Days_Until_Expiry
    FROM Contract c
    WHERE c.contract_status = 'Active'
      AND c.contract_endDate BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 540 DAY)
    ORDER BY c.contract_endDate ASC, c.contract_value DESC;
END$$


CREATE PROCEDURE sp_ContractTrendsByYearAndType()
BEGIN
    -- Business Justification:
    -- Shows how the number and value of contracts evolve over time broken down by type.
    -- This supports long-term trend analysis and strategic planning for NIL and sponsorship revenue.
    SELECT
        YEAR(c.contract_startDate) AS Start_Year,
        CASE 
            WHEN bc.BC_contractID IS NOT NULL THEN 'Business'
            WHEN ec.EC_contractID IS NOT NULL THEN 'Endorsement'
            WHEN la.LA_contractID IS NOT NULL THEN 'Licensing'
            ELSE 'Generic'
        END AS Contract_Type,
        COUNT(*) AS Num_Contracts,
        CONCAT('$', FORMAT(AVG(c.contract_value), 2)) AS Avg_Contract_Value,
        CONCAT('$', FORMAT(SUM(c.contract_value), 2)) AS Total_Contract_Value
    FROM Contract c
    LEFT JOIN BusinessContract bc 
        ON c.contractID = bc.BC_contractID
    LEFT JOIN EndorsementContract ec 
        ON c.contractID = ec.EC_contractID
    LEFT JOIN LicensingAgreements la 
        ON c.contractID = la.LA_contractID
    GROUP BY Start_Year, Contract_Type
    ORDER BY Start_Year, Contract_Type;
END$$


CREATE PROCEDURE sp_LicensingRoyaltyShare()
BEGIN
    -- Business Justification:
    -- Calculates licensing royalty amounts and their percentage of the overall contract value.
    -- This helps evaluate whether royalty terms are favorable and comparable across deals.
    SELECT
        c.contractID AS Contract_ID,
        CONCAT('$', FORMAT(c.contract_value, 2)) AS Contract_Value,
        CONCAT('$', FORMAT(la.LA_licensingRoyalty, 2)) AS Licensing_Royalty,
        ROUND((la.LA_licensingRoyalty / c.contract_value) * 100, 2) AS Royalty_Percent_Of_Contract
    FROM LicensingAgreements la
    JOIN Contract c 
        ON la.LA_contractID = c.contractID
    WHERE c.contract_status = 'Active'
    ORDER BY Royalty_Percent_Of_Contract DESC;
END$$


-- TRIGGERS

-- Trigger 1: UpdatePlayerStartingStatus
-- Purpose: Automatically update a player's Play_startingStatus based on their
-- performance rating from the most recently inserted GameStatistics row.
-- If a player's rating reaches a high level, they are promoted to 'Starter' status;
-- a medium rating maintains 'Rotation' status; and a low rating results in 'Bench' status.
-- This keeps the player status synchronized with their actual game performance without
-- duplicating the Player–GameStatistics relationship.

CREATE TRIGGER UpdatePlayerStartingStatus
AFTER INSERT ON GameStatistics
FOR EACH ROW
BEGIN
    UPDATE Player
    SET Play_startingStatus =
        CASE
            WHEN NEW.GS_rating >= 80 THEN 'Starter'
            WHEN NEW.GS_rating >= 50 THEN 'Rotation'
            ELSE 'Bench'
        END
    WHERE Play_ID = NEW.Play_ID;
END$$


-- Trigger 2: UpdateGameResult
-- Purpose: Automatically update a Game's Game_result field based on the aggregated
-- rating scores from all GameStatistics records for that game.
-- This allows the system to derive game outcomes from individual player performances
-- and statistics, providing a data-driven result without manually entering the outcome.
-- This maintains data consistency between detailed player statistics and the overall game result.

CREATE TRIGGER UpdateGameResult
AFTER INSERT ON GameStatistics
FOR EACH ROW
BEGIN
    UPDATE Game
    SET Game_result =
        CASE
            WHEN (SELECT AVG(CAST(GS_rating AS DECIMAL(10,2)))
                  FROM GameStatistics
                  WHERE Game_ID = NEW.Game_ID) >= 70 THEN 'Win'
            WHEN (SELECT AVG(CAST(GS_rating AS DECIMAL(10,2)))
                  FROM GameStatistics
                  WHERE Game_ID = NEW.Game_ID) >= 40 THEN 'Draw'
            ELSE 'Loss'
        END
    WHERE Game_ID = NEW.Game_ID;
END$$

DELIMITER ;
