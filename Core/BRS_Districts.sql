-- BRS_Districts
-- Author: Sanakan
-- DateCreated: 1/1/2024 7:23:31 PM
--------------------------------------------------------------
INSERT INTO Types (Type, Kind) VALUES ('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 'KIND_DISTRICT');

INSERT INTO Districts (DistrictType,
						Name,
						Description,
						PlunderType,
						PlunderAmount,
						AdvisorType,
						Cost,
						HitPoints,
						CanAttack,
						CostProgressionModel,
						CostProgressionParam1,
						Maintenance,
						RequiresPlacement,
						RequiresPopulation,
						AllowsHolyCity,
						ZOC,
						CaptureRemovesBuildings,
						CaptureRemovesCityDefenses,
						MilitaryDomain,
						Appeal,
						CityStrengthModifier,
						TraitType,
						CaptureRemovesDistrict,
						MaxPerPlayer,
						CitizenSlots,
						AirSlots,
						PrereqTech,
						NoAdjacentCity,
						Aqueduct,
						InternalOnly)
VALUES	('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', -- DistrictType
		'LOC_DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS_NAME', -- Name
		'LOC_DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS_DESCRIPTION', -- Description
		'PLUNDER_SCIENCE', -- PlunderType
		'25', -- PlunderAmount
		'ADVISOR_TECHNOLOGY', -- AdvisorType
		'65', -- Cost
		'100', -- HitPoints
		'1', -- CanAttack
		'COST_PROGRESSION_NUM_UNDER_AVG_PLUS_TECH', -- CostProgressionModel
		'40', -- CostProgressionParam1
		'3', -- Maintenance
		'1', -- RequiresPlacement
		'1', -- RequiresPopulation
		'0', -- AllowsHolyCity
		'1', -- Zoc.
		'0', -- CaptureRemovesBuildings
		'1', -- CaptureRemovesCityDefenses
		'DOMAIN_LAND', -- MilitaryDomain
		'1', -- Appeal
		'1', -- CityStrengthModifier
		'TRAIT_CIVILIZATION_DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', -- TraitType
		'0', -- CaptureRemovesDistrict
		'-1', -- MaxPerPlayer
		'2', -- CitizenSlots
		'0', -- AirSlots
		'TECH_EDUCATION', -- PrereqTech
		'0', -- Aqueduct
		'0', -- NoAdjacentCity
		'0'); -- InternalOnly

INSERT INTO District_CitizenYieldChanges (DistrictType, YieldType, YieldChange) VALUES
('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 'YIELD_SCIENCE', '1'),
		('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 'YIELD_CULTURE', '1');

INSERT INTO Adjacency_YieldChanges (ID,
									Description,
									YieldType,
									YieldChange,
									TilesRequired,
									AdjacentDistrict)
VALUES
-- Otherworldly nexus positive yields.
		('BRS_OTHERWORLDLY_NEXUS_SCIENCE',
		'LOC_DISTRICT_OTHERWORLDLY_NEXUS_SCIENCE_ADJACENCY_DESCRIPTION',
		'YIELD_SCIENCE',
		'2',
		'1',
		'DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS'),
		--------------------------------------------------------------
		('BRS_OTHERWORLDLY_NEXUS_CULTURE',
		'LOC_DISTRICT_OTHERWORLDLY_NEXUS_CULTURE_ADJACENCY_DESCRIPTION',
		'YIELD_CULTURE',
		'2',
		'1',
		'DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS'),
		--------------------------------------------------------------
		('BRS_OTHERWORLDLY_NEXUS_NEGATIVE_GOLD',
		'LOC_DISTRICT_OTHERWORLDLY_NEXUS_NEGATIVE_GOLD_ADJACENCY_DESCRIPTION',
		'YIELD_GOLD',
		'-2',
		'1',
		'DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS'),
-- Aqueduct.
		('BRS_AQUEDUCT_FOOD',
		'LOC_DISTRICT_AQUEDUCT_FOOD_ADJACENCY_DESCRIPTION',
		'YIELD_FOOD',
		'2',
		'1',
		'DISTRICT_AQUEDUCT'),
-- Campus.
		('BRS_CAMPUS_SCIENCE',
		'LOC_DISTRICT_CAMPUS_SCIENCE_ADJACENCY_DESCRIPTION',
		'YIELD_SCIENCE',
		'2',
		'1',
		'DISTRICT_CAMPUS'),
-- Holy site.
		('BRS_HOLY_SITE_FAITH',
		'LOC_DISTRICT_HOLY_SITE_FAITH_ADJACENCY_DESCRIPTION',
		'YIELD_FAITH',
		'2',
		'1',
		'DISTRICT_HOLY_SITE'),
-- Commercial hub.
		('BRS_COMMERCIAL_HUB_GOLD',
		'LOC_DISTRICT_COMMERCIAL_HUB_GOLD_ADJACENCY_DESCRIPTION',
		'YIELD_GOLD',
		'2',
		'1',
		'DISTRICT_COMMERCIAL_HUB'),
-- Industrial zone.
		('BRS_INDUSTRIAL_ZONE_PRODUCTION',
		'LOC_DISTRICT_INDUSTRIAL_ZONE_PRODUCTION_ADJACENCY_DESCRIPTION',
		'YIELD_PRODUCTION',
		'2',
		'1',
		'DISTRICT_INDUSTRIAL_ZONE'),
-- Theater.
		('BRS_THEATER_CULTURE',
		'LOC_DISTRICT_THEATER_CULTURE_ADJACENCY_DESCRIPTION',
		'YIELD_CULTURE',
		'2',
		'1',
		'DISTRICT_THEATER'),
-- Spaceport.
		('BRS_SPACEPORT_SCIENCE',
		'LOC_DISTRICT_SPACEPORT_SCIENCE_ADJACENCY_DESCRIPTION',
		'YIELD_SCIENCE',
		'1',
		'1',
		'DISTRICT_SPACEPORT'),
-- Harbor.
		('BRS_HARBOR_FOOD',
		'LOC_DISTRICT_HARBOR_FOOD_ADJACENCY_DESCRIPTION',
		'YIELD_FOOD',
		'1',
		'1',
		'DISTRICT_HARBOR'),
		--------------------------------------------------------------
		('BRS_HARBOR_GOLD',
		'LOC_DISTRICT_HARBOR_GOLD_ADJACENCY_DESCRIPTION',
		'YIELD_GOLD',
		'1',
		'1',
		'DISTRICT_HARBOR'),
-- Encampment.
		('BRS_ENCAMPMENT_PRODUCTION',
		'LOC_DISTRICT_ENCAMPMENT_PRODUCTION_ADJACENCY_DESCRIPTION',
		'YIELD_PRODUCTION',
		'1',
		'1',
		'DISTRICT_ENCAMPMENT'),
		--------------------------------------------------------------
		('BRS_ENCAMPMENT_GOLD',
		'LOC_DISTRICT_ENCAMPMENT_GOLD_ADJACENCY_DESCRIPTION',
		'YIELD_GOLD',
		'1',
		'1',
		'DISTRICT_ENCAMPMENT');

INSERT INTO District_Adjacencies (DistrictType, YieldChangeId)
VALUES
-- Otherworldly nexus.
		('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 'BRS_OTHERWORLDLY_NEXUS_SCIENCE'),
		('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 'BRS_OTHERWORLDLY_NEXUS_CULTURE'),
		('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 'BRS_OTHERWORLDLY_NEXUS_NEGATIVE_GOLD'),
		('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 'BRS_AQUEDUCT_FOOD'),
		('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 'BRS_CAMPUS_SCIENCE'),
		('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 'BRS_HOLY_SITE_FAITH'),
		('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 'BRS_COMMERCIAL_HUB_GOLD'),
		('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 'BRS_INDUSTRIAL_ZONE_PRODUCTION'),
		('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 'BRS_THEATER_CULTURE'),
		('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 'BRS_SPACEPORT_SCIENCE'),
		('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 'BRS_HARBOR_FOOD'),
		('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 'BRS_HARBOR_GOLD'),
		('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 'BRS_ENCAMPMENT_PRODUCTION'),
		('DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 'BRS_ENCAMPMENT_GOLD');

