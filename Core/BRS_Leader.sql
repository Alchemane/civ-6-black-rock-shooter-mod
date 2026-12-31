-- Black Rock Shooter.
-- Author: Sanakan
-- DateCreated: 2/3/2023 10:15:02 PM
--------------------------------------------------------------
-- Types.
INSERT INTO Types (Type, Kind) VALUES ('LEADER_SGA_BRS', 'KIND_LEADER');

-- Leaders.
INSERT INTO Leaders (LeaderType, Name, InheritFrom, SceneLayers) VALUES ('LEADER_SGA_BRS', 'LOC_LEADER_SGA_BRS_NAME', 'LEADER_DEFAULT', 4);

-- Leader quotes.
INSERT INTO LeaderQuotes (LeaderType, Quote) VALUES ('LEADER_SGA_BRS', 'LOC_PEDIA_LEADERS_PAGE_LEADER_SGA_BRS_QUOTE');

-- Loading info.
INSERT INTO LoadingInfo (LeaderType, BackgroundImage, ForegroundImage, PlayDawnOfManAudio) VALUES
('LEADER_SGA_BRS', 'LEADER_SGA_BRS_BACKGROUND', 'LEADER_SGA_BRS_NEUTRAL', 0);

-- Civilization leaders.
INSERT INTO CivilizationLeaders (CivilizationType, LeaderType, CapitalName) VALUES
('CIVILIZATION_SGA_BRS', 'LEADER_SGA_BRS', 'LOC_CITY_NAME_SGA_BRS_1');

-- Leader traits.
-- Types.
INSERT INTO Types (Type, Kind) VALUES ('TRAIT_SGA_LEADER_BRS_BURNING_EYE', 'KIND_TRAIT');

-- Traits.
INSERT INTO Traits (TraitType, Name, Description) VALUES
('TRAIT_SGA_LEADER_BRS_BURNING_EYE', 'LOC_TRAIT_SGA_LEADER_BRS_BURNING_EYE_NAME', 'LOC_TRAIT_SGA_LEADER_BRS_BURNING_EYE_DESCRIPTION');

-- Leader traits.
INSERT INTO LeaderTraits (LeaderType, TraitType) VALUES ('LEADER_SGA_BRS', 'TRAIT_SGA_LEADER_BRS_BURNING_EYE');
