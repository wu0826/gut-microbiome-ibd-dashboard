-- Invented demo values. They have no clinical interpretation.
USE gut_precision_medicine_demo;
START TRANSACTION;

INSERT INTO participants (participant_id, diagnosis, cohort) VALUES
  ('DEMO01', 'CD', 'IBD'),
  ('DEMO02', 'nonIBD', 'Healthy'),
  ('DEMO03', 'nonIBD', 'Healthy');

INSERT INTO samples (sample_id, external_id, participant_id, week_num, diagnosis, fecalcal) VALUES
  (1, 'DEMO01W00', 'DEMO01', 0, 'CD', 140),
  (2, 'DEMO01W04', 'DEMO01', 4, 'CD', 180),
  (3, 'DEMO01W08', 'DEMO01', 8, 'CD', 265),
  (4, 'DEMO01W12', 'DEMO01', 12, 'CD', 200),
  (5, 'DEMO02W00', 'DEMO02', 0, 'nonIBD', 28),
  (6, 'DEMO02W04', 'DEMO02', 4, 'nonIBD', 32),
  (7, 'DEMO02W12', 'DEMO02', 12, 'nonIBD', 30),
  (8, 'DEMO03W00', 'DEMO03', 0, 'nonIBD', 40),
  (9, 'DEMO03W04', 'DEMO03', 4, 'nonIBD', 34),
  (10, 'DEMO03W12', 'DEMO03', 12, 'nonIBD', 38);

INSERT INTO taxa (taxa_id, taxa_name) VALUES
  (1, 'Bacteroides vulgatus'),
  (2, 'Faecalibacterium prausnitzii'),
  (3, 'Escherichia coli'),
  (4, 'Ruminococcus gnavus'),
  (5, 'Akkermansia muciniphila');

INSERT INTO key_species (taxa_name, display_name, display_order) VALUES
  ('Bacteroides vulgatus', 'B. vulgatus', 1),
  ('Faecalibacterium prausnitzii', 'F. prausnitzii', 2),
  ('Escherichia coli', 'E. coli', 3),
  ('Ruminococcus gnavus', 'R. gnavus', 4),
  ('Akkermansia muciniphila', 'A. muciniphila', 5);

INSERT INTO sample_taxa_abundance (sample_id, taxa_id, abundance) VALUES
  (1, 1, 4.2),
  (1, 2, 6.5),
  (1, 3, 2.1),
  (1, 4, 1.2),
  (1, 5, 1.1),
  (2, 1, 3.9),
  (2, 2, 5.1),
  (2, 3, 5.8),
  (2, 4, 2.2),
  (2, 5, 0.8),
  (3, 1, 3.2),
  (3, 2, 3.2),
  (3, 3, 11.2),
  (3, 4, 4.3),
  (3, 5, 0.5),
  (4, 1, 3.7),
  (4, 2, 4.0),
  (4, 3, 8.2),
  (4, 4, 2.9),
  (4, 5, 0.7),
  (5, 1, 6.1),
  (5, 2, 8.2),
  (5, 3, 0.4),
  (5, 4, 0.2),
  (5, 5, 2.1),
  (6, 1, 5.7),
  (6, 2, 9.1),
  (6, 3, 0.3),
  (6, 4, 0.2),
  (6, 5, 2.3),
  (7, 1, 5.9),
  (7, 2, 8.8),
  (7, 3, 0.4),
  (7, 4, 0.2),
  (7, 5, 2.2),
  (8, 1, 5.0),
  (8, 2, 7.9),
  (8, 3, 0.6),
  (8, 4, 0.3),
  (8, 5, 1.8),
  (9, 1, 5.4),
  (9, 2, 8.1),
  (9, 3, 0.5),
  (9, 4, 0.4),
  (9, 5, 1.9),
  (10, 1, 5.2),
  (10, 2, 8.4),
  (10, 3, 0.5),
  (10, 4, 0.3),
  (10, 5, 1.9);

COMMIT;
