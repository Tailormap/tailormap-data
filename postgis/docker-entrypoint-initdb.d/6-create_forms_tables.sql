\connect geodata

SET ROLE geodata;
SET SESSION AUTHORIZATION geodata;

-- Tables for testing edit forms, such as combination lists (allowed combinations of values of several attributes).
-- The combination lists themselves are configured in Tailormap, not in this database.

CREATE TABLE forms.observation
(
    id             SERIAL PRIMARY KEY,
    geom           geometry(POINT, 28992) NOT NULL,
    species_group  VARCHAR(100)           NOT NULL,
    species        VARCHAR(100),
    behaviour      VARCHAR(100),
    stage          VARCHAR(100),
    material       VARCHAR(100),
    surveyor       VARCHAR(100)           NOT NULL,
    surveyor_email VARCHAR(255)           NOT NULL,
    amount         INTEGER,
    remark         TEXT
);

INSERT INTO forms.observation (geom, species_group, species, behaviour, stage, material, surveyor, surveyor_email,
                               amount, remark)
VALUES (st_geomfromtext('POINT(132940 457700)', 28992), 'Birds', 'House sparrow', 'Singing', 'Adult', NULL,
        'Surveyor One', 'one@example.com', 2, NULL),
       (st_geomfromtext('POINT(132960 457720)', 28992), 'Mammals', 'Badger', 'Tracks', NULL, NULL,
        'Surveyor Four', 'four@example.com', 1, NULL),
       (st_geomfromtext('POINT(132980 457740)', 28992), 'Survey', 'Badger', NULL, NULL, 'Camera',
        'Surveyor Four', 'survey@example.com', 1, NULL),
       (st_geomfromtext('POINT(133000 457760)', 28992), 'Mammals', NULL, NULL, NULL, NULL,
        'Surveyor One', 'one@example.com', NULL, 'Only the required attributes'),
       (st_geomfromtext('POINT(133020 457780)', 28992), 'Birds', 'Badger', NULL, NULL, NULL,
        'Surveyor One', 'one@example.com', 1, 'Stored values that do not match a combination list');
