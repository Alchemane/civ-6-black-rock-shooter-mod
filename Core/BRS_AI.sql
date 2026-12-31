-- Black Rock Shooter unique district and unit preferences.
INSERT INTO AiListTypes (ListType) VALUES
('SGA_BRS_DISTRICTS'),
('SGA_BRS_UNITS');

INSERT INTO AiLists (ListType, LeaderType, System) VALUES
('SGA_BRS_DISTRICTS', 'LEADER_SGA_BRS', 'Districts'),
('SGA_BRS_UNITS', 'LEADER_SGA_BRS', 'Units');

INSERT INTO AiFavoredItems (ListType, Item, Favored, Value) VALUES
('SGA_BRS_UNITS', 'UNIT_SGA_BRS_BLACK_ROCK_INFANTRY', 1, 100),
('SGA_BRS_DISTRICTS', 'DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS', 1, 100);
