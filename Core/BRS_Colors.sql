-- Black Rock Shooter player colors.
-- Author: Safeguard
-- DateCreated: 2/15/2023 9:14:07 PM
--------------------------------------------------------------
INSERT INTO Colors(Type, Color) -- Rgba.
VALUES	('COLOR_PLAYER_SGA_BRS_LEADER_BRS_PRIMARY', '23,48,86,255'), -- Midnight blue.
        ('COLOR_PLAYER_SGA_BRS_LEADER_BRS_SECONDARY', '255,255,255,255'), -- White.
        ('COLOR_PLAYER_SGA_BRS_LEADER_BRS_PRIMARY1', '45,38,118,255'), -- Indigo.
        ('COLOR_PLAYER_SGA_BRS_LEADER_BRS_SECONDARY1', '255,255,255,255'), -- White.
        ('COLOR_PLAYER_SGA_BRS_LEADER_BRS_PRIMARY2', '64,73,82,255'), -- Charcoal grey.
        ('COLOR_PLAYER_SGA_BRS_LEADER_BRS_SECONDARY2', '255,255,255,255'), -- White.
        ('COLOR_PLAYER_SGA_BRS_LEADER_BRS_PRIMARY3', '20,101,112,255'), -- Deep teal.
        ('COLOR_PLAYER_SGA_BRS_LEADER_BRS_SECONDARY3', '255,255,255,255'); -- White.

INSERT INTO PlayerColors (Type, Usage, PrimaryColor, SecondaryColor, Alt1PrimaryColor, Alt1SecondaryColor, Alt2PrimaryColor, Alt2SecondaryColor, Alt3PrimaryColor, Alt3SecondaryColor) VALUES
('LEADER_SGA_BRS', 'Unique',
        'COLOR_PLAYER_SGA_BRS_LEADER_BRS_PRIMARY',
        'COLOR_PLAYER_SGA_BRS_LEADER_BRS_SECONDARY',
        'COLOR_PLAYER_SGA_BRS_LEADER_BRS_PRIMARY1',
        'COLOR_PLAYER_SGA_BRS_LEADER_BRS_SECONDARY1',
        'COLOR_PLAYER_SGA_BRS_LEADER_BRS_PRIMARY2',
        'COLOR_PLAYER_SGA_BRS_LEADER_BRS_SECONDARY2',
        'COLOR_PLAYER_SGA_BRS_LEADER_BRS_PRIMARY3',
        'COLOR_PLAYER_SGA_BRS_LEADER_BRS_SECONDARY3');
