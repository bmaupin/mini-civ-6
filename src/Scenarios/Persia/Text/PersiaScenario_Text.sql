-- UPDATE LocalizedText
-- SET Text = REPLACE(Text, 'Ramses', 'Amasis')
-- WHERE Tag IN (
--   'LOC_DIPLO_DEFEAT_FROM_AI_LEADER_RAMSES_ANY',
--   'LOC_DIPLO_FIRST_MEET_LEADER_RAMSES_ANY'
-- );

-- TODO: Test
UPDATE LocalizedText
SET Text = REPLACE(Text, 'Ramses', 'Amasis');

UPDATE LocalizedText
SET Text = REPLACE(Text, 'Tomyris', 'Amytis');
