-- =========================================================
--  Données de test (compatible PostgreSQL et MySQL)
--  5 catégories, 10 auteurs, 30 livres, 15 étudiants, 20 emprunts
-- =========================================================

INSERT INTO category (label) VALUES
 ('Roman'),
 ('Histoire'),
 ('Poésie'),
 ('Programmation'),
 ('Génie logiciel');

INSERT INTO author (last_name, first_name, nationality) VALUES
 ('Bâ', 'Mariama', 'Sénégalaise'),
 ('Diop', 'Cheikh Anta', 'Sénégalaise'),
 ('Sembène', 'Ousmane', 'Sénégalaise'),
 ('Kane', 'Cheikh Hamidou', 'Sénégalaise'),
 ('Senghor', 'Léopold Sédar', 'Sénégalaise'),
 ('Sow Fall', 'Aminata', 'Sénégalaise'),
 ('Martin', 'Robert C.', 'Américaine'),
 ('Bloch', 'Joshua', 'Américaine'),
 ('Fowler', 'Martin', 'Britannique'),
 ('Knuth', 'Donald', 'Américaine');

-- available_copies est recalculé plus bas à partir des emprunts en cours
INSERT INTO book (isbn, title, publication_year, publisher, page_count, total_copies, available_copies, category_id, author_id) VALUES
 ('978-2-0000-0001-0', 'Une si longue lettre', 1979, 'Nouvelles Éditions Africaines', 131, 4, 4, 1, 1),
 ('978-2-0000-0002-0', 'Un chant écarlate', 1981, 'Nouvelles Éditions Africaines', 250, 2, 2, 1, 1),
 ('978-2-0000-0003-0', 'Nations nègres et culture', 1954, 'Présence Africaine', 572, 3, 3, 2, 2),
 ('978-2-0000-0004-0', 'L''Afrique noire précoloniale', 1960, 'Présence Africaine', 278, 2, 2, 2, 2),
 ('978-2-0000-0005-0', 'Antériorité des civilisations nègres', 1967, 'Présence Africaine', 301, 2, 2, 2, 2),
 ('978-2-0000-0006-0', 'Civilisation ou barbarie', 1981, 'Présence Africaine', 526, 2, 2, 2, 2),
 ('978-2-0000-0007-0', 'Les Bouts de bois de Dieu', 1960, 'Le Livre contemporain', 380, 3, 3, 1, 3),
 ('978-2-0000-0008-0', 'Le Mandat', 1966, 'Présence Africaine', 190, 2, 2, 1, 3),
 ('978-2-0000-0009-0', 'Xala', 1973, 'Présence Africaine', 170, 2, 2, 1, 3),
 ('978-2-0000-0010-0', 'Le Docker noir', 1956, 'Debresse', 224, 1, 1, 1, 3),
 ('978-2-0000-0011-0', 'Ô pays, mon beau peuple !', 1957, 'Amiot-Dumont', 250, 1, 1, 1, 3),
 ('978-2-0000-0012-0', 'L''Aventure ambiguë', 1961, 'Julliard', 191, 5, 5, 1, 4),
 ('978-2-0000-0013-0', 'Les Gardiens du temple', 1995, 'Stock', 334, 2, 2, 1, 4),
 ('978-2-0000-0014-0', 'Chants d''ombre', 1945, 'Seuil', 80, 2, 2, 3, 5),
 ('978-2-0000-0015-0', 'Hosties noires', 1948, 'Seuil', 90, 1, 1, 3, 5),
 ('978-2-0000-0016-0', 'Éthiopiques', 1956, 'Seuil', 120, 2, 2, 3, 5),
 ('978-2-0000-0017-0', 'Nocturnes', 1961, 'Seuil', 70, 1, 1, 3, 5),
 ('978-2-0000-0018-0', 'La Grève des bàttu', 1979, 'Nouvelles Éditions Africaines', 131, 3, 3, 1, 6),
 ('978-2-0000-0019-0', 'Le Revenant', 1976, 'Nouvelles Éditions Africaines', 160, 1, 1, 1, 6),
 ('978-2-0000-0020-0', 'L''Appel des arènes', 1982, 'Nouvelles Éditions Africaines', 180, 2, 2, 1, 6),
 ('978-2-0000-0021-0', 'Douceurs du bercail', 1998, 'Nouvelles Éditions Ivoiriennes', 220, 1, 1, 1, 6),
 ('978-2-0000-0022-0', 'Clean Code', 2008, 'Prentice Hall', 464, 4, 4, 4, 7),
 ('978-2-0000-0023-0', 'Clean Architecture', 2017, 'Prentice Hall', 432, 2, 2, 5, 7),
 ('978-2-0000-0024-0', 'The Clean Coder', 2011, 'Prentice Hall', 256, 1, 1, 5, 7),
 ('978-2-0000-0025-0', 'Effective Java', 2018, 'Addison-Wesley', 412, 3, 3, 4, 8),
 ('978-2-0000-0026-0', 'Java Puzzlers', 2005, 'Addison-Wesley', 312, 1, 1, 4, 8),
 ('978-2-0000-0027-0', 'Refactoring', 2018, 'Addison-Wesley', 448, 2, 2, 5, 9),
 ('978-2-0000-0028-0', 'Patterns of Enterprise Application Architecture', 2002, 'Addison-Wesley', 560, 1, 1, 5, 9),
 ('978-2-0000-0029-0', 'UML Distilled', 2003, 'Addison-Wesley', 208, 2, 2, 5, 9),
 ('978-2-0000-0030-0', 'The Art of Computer Programming, Vol. 1', 1968, 'Addison-Wesley', 672, 1, 1, 4, 10);

INSERT INTO student (student_number, last_name, first_name, email, program, level) VALUES
 ('L3-001', 'Ndiaye', 'Awa', 'awa.ndiaye@isi.sn', 'Génie logiciel', 'L3'),
 ('L3-002', 'Diop', 'Moussa', 'moussa.diop@isi.sn', 'Génie logiciel', 'L3'),
 ('L3-003', 'Sarr', 'Fatou', 'fatou.sarr@isi.sn', 'Réseaux et télécoms', 'L3'),
 ('L3-004', 'Fall', 'Ibrahima', 'ibrahima.fall@isi.sn', 'Génie logiciel', 'L3'),
 ('L3-005', 'Gueye', 'Mame Diarra', 'mame.gueye@isi.sn', 'Systèmes dinformation', 'L3'),
 ('L2-011', 'Ba', 'Ousmane', 'ousmane.ba@isi.sn', 'Génie logiciel', 'L2'),
 ('L2-012', 'Sy', 'Khady', 'khady.sy@isi.sn', 'Réseaux et télécoms', 'L2'),
 ('L2-013', 'Faye', 'Cheikh', 'cheikh.faye@isi.sn', 'Génie logiciel', 'L2'),
 ('L1-021', 'Mbaye', 'Aïssatou', 'aissatou.mbaye@isi.sn', 'Informatique', 'L1'),
 ('L1-022', 'Sow', 'Mamadou', 'mamadou.sow@isi.sn', 'Informatique', 'L1'),
 ('M1-031', 'Cissé', 'Ndeye Fatou', 'ndeye.cisse@isi.sn', 'Génie logiciel', 'M1'),
 ('M1-032', 'Kane', 'Abdou', 'abdou.kane@isi.sn', 'Data science', 'M1'),
 ('M2-041', 'Thiam', 'Seynabou', 'seynabou.thiam@isi.sn', 'Sécurité informatique', 'M2'),
 ('M2-042', 'Dieng', 'Pape', 'pape.dieng@isi.sn', 'Génie logiciel', 'M2'),
 ('L3-006', 'Wade', 'Coumba', 'coumba.wade@isi.sn', 'Systèmes dinformation', 'L3');

-- 8 emprunts rendus (dont 5 rendus en retard, avec pénalité), 7 en cours dans les délais, 5 en cours EN RETARD
INSERT INTO loan (student_id, book_id, loan_date, due_date, return_date, penalty) VALUES
 (1, 22, CURRENT_DATE - INTERVAL '40' DAY, CURRENT_DATE - INTERVAL '26' DAY, CURRENT_DATE - INTERVAL '25' DAY, 100),
 (2, 12, CURRENT_DATE - INTERVAL '35' DAY, CURRENT_DATE - INTERVAL '21' DAY, CURRENT_DATE - INTERVAL '20' DAY, 100),
 (3, 1, CURRENT_DATE - INTERVAL '30' DAY, CURRENT_DATE - INTERVAL '16' DAY, CURRENT_DATE - INTERVAL '10' DAY, 600),
 (4, 25, CURRENT_DATE - INTERVAL '28' DAY, CURRENT_DATE - INTERVAL '14' DAY, CURRENT_DATE - INTERVAL '27' DAY, 0),
 (5, 3, CURRENT_DATE - INTERVAL '60' DAY, CURRENT_DATE - INTERVAL '46' DAY, CURRENT_DATE - INTERVAL '40' DAY, 600),
 (6, 7, CURRENT_DATE - INTERVAL '50' DAY, CURRENT_DATE - INTERVAL '36' DAY, CURRENT_DATE - INTERVAL '45' DAY, 0),
 (11, 27, CURRENT_DATE - INTERVAL '45' DAY, CURRENT_DATE - INTERVAL '31' DAY, CURRENT_DATE - INTERVAL '31' DAY, 0),
 (13, 23, CURRENT_DATE - INTERVAL '33' DAY, CURRENT_DATE - INTERVAL '19' DAY, CURRENT_DATE - INTERVAL '18' DAY, 100),
 (1, 12, CURRENT_DATE - INTERVAL '5' DAY, CURRENT_DATE + INTERVAL '9' DAY, NULL, 0),
 (1, 25, CURRENT_DATE - INTERVAL '3' DAY, CURRENT_DATE + INTERVAL '11' DAY, NULL, 0),
 (2, 22, CURRENT_DATE - INTERVAL '10' DAY, CURRENT_DATE + INTERVAL '4' DAY, NULL, 0),
 (3, 7, CURRENT_DATE - INTERVAL '2' DAY, CURRENT_DATE + INTERVAL '12' DAY, NULL, 0),
 (4, 14, CURRENT_DATE - INTERVAL '8' DAY, CURRENT_DATE + INTERVAL '6' DAY, NULL, 0),
 (9, 18, CURRENT_DATE - INTERVAL '6' DAY, CURRENT_DATE + INTERVAL '8' DAY, NULL, 0),
 (12, 30, CURRENT_DATE - INTERVAL '12' DAY, CURRENT_DATE + INTERVAL '2' DAY, NULL, 0),
 (5, 1, CURRENT_DATE - INTERVAL '20' DAY, CURRENT_DATE - INTERVAL '6' DAY, NULL, 0),
 (6, 22, CURRENT_DATE - INTERVAL '25' DAY, CURRENT_DATE - INTERVAL '11' DAY, NULL, 0),
 (7, 3, CURRENT_DATE - INTERVAL '30' DAY, CURRENT_DATE - INTERVAL '16' DAY, NULL, 0),
 (14, 8, CURRENT_DATE - INTERVAL '18' DAY, CURRENT_DATE - INTERVAL '4' DAY, NULL, 0),
 (15, 13, CURRENT_DATE - INTERVAL '16' DAY, CURRENT_DATE - INTERVAL '2' DAY, NULL, 0);

-- Stock disponible = total - emprunts en cours
UPDATE book SET available_copies = total_copies - (
    SELECT COUNT(*) FROM loan l WHERE l.book_id = book.id AND l.return_date IS NULL
);
