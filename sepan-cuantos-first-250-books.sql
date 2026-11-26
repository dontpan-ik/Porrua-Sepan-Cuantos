-- ============================================================
-- Sepan Cuantos... — First 250 Books
-- Editorial Porrua, Mexico
-- ============================================================
-- A simple database with all 250 books of the collection
-- "Sepan Cuantos" (Editorial Porrua), numbers 1 to 250.
--
-- Each book has: number, code, title, author, source note,
-- and a flagged marker for entries with a disagreement,
-- an expanded/full title, an attribution caveat, or
-- contents that could not be verified (39 flagged entries).
--
-- How to use
-- ----------
-- SQLite:
--   sqlite3 sepan_cuantos.db < sepan-cuantos-first-250-books.sql
--
-- MySQL / MariaDB:
--   CREATE DATABASE sepan_cuantos CHARACTER SET utf8mb4;
--   mysql -u root -p sepan_cuantos < sepan-cuantos-first-250-books.sql
--
-- PostgreSQL:
--   createdb sepan_cuantos
--   psql sepan_cuantos -f sepan-cuantos-first-250-books.sql
--   Note: in PostgreSQL, change `flagged INTEGER` below if you
--   prefer BOOLEAN and use TRUE/FALSE instead of 1/0.
--
-- Source: Porrua's own "Lista de Precios: Coleccion Sepan
-- Cuantos" (18 May 2012), spot-checked against ELEM,
-- porrua.mx, CiNii Books and university library catalogues.
-- Primary source listed by Porrua / Scribd:
-- https://es.scribd.com/document/732266555/Lista-de-la-Coleccion-Sepan-Cuantos-de-Porrua
-- ============================================================

-- Start clean — safe to re-run this script.
DROP TABLE IF EXISTS books;

CREATE TABLE books (
    number  INTEGER PRIMARY KEY,          -- Collection number, 1 to 250
    code    TEXT NOT NULL UNIQUE,          -- Porrua code, e.g. 'SC001'
    title   TEXT NOT NULL,
    author  TEXT NOT NULL,
    note    TEXT,                          -- Source note for this entry
    flagged INTEGER NOT NULL DEFAULT 0     -- 1 = flagged (see header), 0 = not flagged
            CHECK (flagged IN (0, 1))
);

CREATE INDEX idx_books_author ON books (author);
CREATE INDEX idx_books_title  ON books (title);

-- ------------------------------------------------------------
-- All 250 books, in collection order
-- ------------------------------------------------------------

INSERT INTO books (number, code, title, author, note, flagged) VALUES (1, 'SC001', 'El periquillo sarniento', 'José Joaquín Fernández de Lizardi', 'Scribd SC001. ELEM: Porrúa (Sepan Cuantos…; 1), 1959. First book of the collection, 2 July 1959 (Libelli).', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (2, 'SC002', 'La Ilíada', 'Homero', 'Scribd SC002. ELEM: no. 2, 1959.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (3, 'SC003', 'Los bandidos de Río Frío', 'Manuel Payno', 'Scribd SC003.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (4, 'SC004', 'La Odisea', 'Homero', 'Scribd SC004. ELEM: no. 4, 1960.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (5, 'SC005', 'Historia verdadera de la conquista de la Nueva España', 'Bernal Díaz del Castillo', 'Scribd SC005.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (6, 'SC006', 'El ingenioso hidalgo don Quijote de la Mancha', 'Miguel de Cervantes Saavedra', 'Scribd SC006. ELEM: no. 6, 1960.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (7, 'SC007', 'Cartas de relación', 'Hernán Cortés', 'Scribd SC007.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (8, 'SC008', 'Ocho siglos de poesía en lengua castellana', 'Francisco Montes de Oca (sel.)', 'Scribd SC008. ELEM image title: “Ocho siglos de poesía”.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (9, 'SC009', 'Novelas ejemplares', 'Miguel de Cervantes Saavedra', 'Scribd SC009.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (10, 'SC010', 'Cuatro comedias', 'Juan Ruiz de Alarcón', 'Scribd SC010.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (11, 'SC011', 'Las siete tragedias', 'Esquilo', 'Scribd SC011.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (12, 'SC012', 'Fuente Ovejuna', 'Félix Lope de Vega Carpio', 'Scribd SC012.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (13, 'SC013', 'Diálogos (2 tomos) — 13A–B', 'Platón', 'Scribd SC013A-B. A single-volume Diálogos (SC013) is also listed in the 2012 list; the 2-volume set is the 13A–B split.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (14, 'SC014', 'Las siete tragedias', 'Sófocles', 'Scribd SC014.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (15, 'SC015', 'La Divina Comedia', 'Dante Alighieri', 'Scribd SC015. ELEM: no. 15, 1962.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (16, 'SC016', 'Fábulas', 'Varios autores', 'Scribd SC016, “VARIOS AUTORES”.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (17, 'SC017', 'Rimas, leyendas y narraciones', 'Gustavo Adolfo Bécquer', 'Scribd SC017.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (18, 'SC018', 'Mil y un sonetos mexicanos', 'Sin autor (sel. Salvador Novo)', 'Scribd SC018 “SIN AUTOR”. ELEM: selección y notas preliminares de Salvador Novo, no. 18, 1963.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (19, 'SC019', 'Cuentos y cuaresmas del Duque Job', 'Manuel Gutiérrez Nájera', 'Scribd SC019. Catalogues/ELEM: “Cuentos y cuaresmas del Duque Job”.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (20, 'SC020', 'Comentarios de la Guerra de las Galias y Guerra Civil', 'Julio César (Cayo Julio César)', 'Scribd SC020. ELEM: no. 20, 1963.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (21, 'SC021', 'Fausto y Werther', 'Johann Wolfgang von Goethe', 'Scribd SC021.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (22, 'SC022', 'Panorama literario de los pueblos nahuas', 'Ángel María Garibay Kintana', 'Scribd SC022.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (23, 'SC023', 'Joyas de la amistad engarzadas en una antología', 'Salvador Novo', 'Scribd SC023.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (24, 'SC024', 'Las diecinueve tragedias', 'Eurípides', 'Scribd SC024.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (25, 'SC025', 'México en 1554 y Túmulo imperial', 'Francisco Cervantes de Salazar', 'Scribd SC025.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (26, 'SC026', 'Vidas paralelas', 'Plutarco', 'Scribd SC026.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (27, 'SC027', 'Voces de Oriente: antología de textos literarios del Cercano Oriente', 'Ángel María Garibay (trad., introd. y notas)', 'Scribd SC027 says “SIN AUTOR” — not followed for authorship. ELEM: trad./introd./notas de Ángel María Garibay, no. 27, 1963; Guanajuato Koha: no. 27.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (28, 'SC028', 'El conde Lucanor', 'Juan Manuel, Infante de Castilla (Don Juan Manuel)', 'Scribd SC028.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (29, 'SC029', 'Historia antigua de México', 'Francisco Javier Clavijero', 'Scribd SC029.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (30, 'SC030', 'Imitación de Cristo', 'Tomás de Kempis', 'Scribd SC030.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (31, 'SC031', 'Mitología griega', 'Ángel María Garibay Kintana', 'Scribd SC031. ELEM fuller title: “Mitología griega, dioses y héroes”.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (32, 'SC032', 'El vergonzoso en palacio', 'Tirso de Molina', 'Scribd SC032.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (33, 'SC033', 'La luna nueva', 'Rabindranath Tagore', 'Scribd SC033.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (34, 'SC034', 'Lazarillo de Tormes', 'Anónimo (Sin autor in Scribd)', 'Scribd SC034 “SIN AUTOR”.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (35, 'SC035', 'Milagros de Nuestra Señora', 'Gonzalo de Berceo', 'Scribd SC035. ELEM image title adds: Vida de Santo Domingo de Silos; Vida de San Millán de Cogolla; Vida de Santa Oria; Martirio de San Lorenzo.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (36, 'SC036', 'Popol Vuh', 'Anónimo (Sin autor in Scribd)', 'Scribd SC036 (spelled “POPOL WUJ” in Scribd).', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (37, 'SC037', 'Teogonía e Historia de los mexicanos', 'Ángel María Garibay Kintana', 'Scribd SC037.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (38, 'SC038', 'Historia de la literatura hispanoamericana', 'Raimundo Lazo', 'Scribd SC038. General history — distinct from no. 65.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (39, 'SC039', 'Ensayo político sobre el reino de la Nueva España', 'Alejandro de Humboldt', 'Scribd SC039.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (40, 'SC040', 'Florecillas de San Francisco de Asís', 'Francisco de Asís (San)', 'Scribd SC040.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (41, 'SC041', 'La vida es sueño ; El alcalde de Zalamea', 'Pedro Calderón de la Barca', 'Scribd SC041, short title “VIDA ES SUEÑO EL ALCALDE DE ZALAMEA, LA”. Fuller contents not verified beyond these two works.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (42, 'SC042', 'Azul', 'Rubén Darío', 'Scribd SC042. ELEM fuller contents: Azul; El salmo de la pluma; Cantos de vida y esperanza; Otros poemas.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (43, 'SC043', 'Poesía tradicional de los judíos españoles', 'Sin autor (anónimo / antología)', 'Scribd SC043 “SIN AUTOR”. ELEM: no. 43, 1966.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (44, 'SC044', 'Historia de la literatura mexicana', 'Carlos González Peña', 'Scribd SC044. ELEM lists this under Narrativa (1928 ed. cited as no. 44).', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (45, 'SC045', 'Historia de las divisiones territoriales de México', 'Edmundo O''Gorman', 'Scribd SC045.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (46, 'SC046', 'María', 'Jorge Isaacs', 'Scribd SC046.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (47, 'SC047', 'Revistas históricas sobre la intervención francesa en México', 'José María Iglesias', 'Scribd SC047, title truncated in Scribd.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (48, 'SC048', 'Libro de los Salmos', 'Sin autor', 'Scribd SC048 “SIN AUTOR”.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (49, 'SC049', 'Facundo (Facundo, civilización y barbarie)', 'Domingo Faustino Sarmiento', 'Scribd SC049 “FACUNDO”. Open Library/WorldCat: no. 49.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (50, 'SC050', 'Las moradas', 'Santa Teresa de Jesús', 'Scribd SC050.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (51, 'SC051', 'Sabiduría de Israel: tres obras de la cultura judía', 'Ángel María Garibay (trad., sel. y notas)', 'Scribd SC051 says “SIN AUTOR” — not followed for authorship. ELEM: traducción, selección y notas de Ángel María Garibay.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (52, 'SC052', 'Diálogo de la lengua', 'Juan de Valdés', 'Scribd SC052.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (53, 'SC053', 'El criterio', 'Jaime Balmes (Jaime Luciano Balmes y Urpiá)', 'Scribd SC053.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (54, 'SC054', 'Proverbios de Salomón', 'Sin autor', 'Scribd SC054 “SIN AUTOR”.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (55, 'SC055', 'Morelos, siervo de la nación', 'Ubaldo Vargas Martínez', 'Scribd SC055.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (56, 'SC056', 'Pepita Jiménez', 'Juan Valera', 'Scribd SC056.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (57, 'SC057', 'Los indios de México y Nueva España', 'Bartolomé de las Casas (Fray)', 'Scribd SC057.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (58, 'SC058', 'Don Juan Tenorio', 'José Zorrilla', 'Scribd SC058.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (59, 'SC059', 'La ciudad de Dios', 'San Agustín', 'Scribd SC059.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (60, 'SC060', 'Boy', 'Luis P. Coloma (Padre Luis Coloma)', 'Scribd SC060. ELEM: no. 60, 1966.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (61, 'SC061', 'El Zarco', 'Ignacio Manuel Altamirano', 'Scribd SC061.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (62, 'SC062', 'Clemencia ; Cuentos de invierno', 'Ignacio Manuel Altamirano', 'Scribd SC062 “CLEMENCIA CUENTOS DE INVIERNO”. Fuller contents not verified beyond these works.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (63, 'SC063', 'Astucia', 'Luis Gonzaga Inclán', 'Scribd SC063.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (64, 'SC064', 'Peñas arriba', 'José María de Pereda', 'Scribd SC064.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (65, 'SC065', 'Historia de la literatura hispanoamericana, 1780–1914', 'Raimundo Lazo', 'Scribd SC065. Discrepancy: 2000 ed. says 1780–1914; 1997 ed. says 1708–1914. Later (2000) edition followed.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (66, 'SC066', 'Platero y yo', 'Juan Ramón Jiménez', 'Scribd SC066.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (67, 'SC067', 'Las once comedias', 'Aristófanes', 'Scribd SC067.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (68, 'SC068', 'Lecturas para mujeres', 'Gabriela Mistral', 'Scribd SC068.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (69, 'SC069', 'Miau', 'Benito Pérez Galdós', 'Scribd SC069. ELEM: no. 69, 1967.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (70, 'SC070', 'Ética nicomaquea', 'Aristóteles', 'Scribd SC070.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (71, 'SC071', 'La Quijotita y su prima', 'José Joaquín Fernández de Lizardi', 'Scribd SC071.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (72, 'SC072', 'La cabaña del tío Tom', 'Harriet Beecher Stowe', 'Scribd SC072.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (73, 'SC073', 'Los tres mosqueteros', 'Alejandro Dumas (Alexandre Dumas)', 'Scribd SC073. ELEM: no. 73, 1967.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (74, 'SC074', 'La vida en México', 'Madame Calderón de la Barca', 'Scribd SC074.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (75, 'SC075', 'Veinte años después', 'Alejandro Dumas (Alexandre Dumas)', 'Scribd SC075. ELEM: no. 75, 1967.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (76, 'SC076', 'Libro de buen amor', 'Arcipreste de Hita (Juan Ruiz)', 'Scribd SC076.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (77, 'SC077', 'Los miserables', 'Victor Hugo', 'Scribd SC077.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (78, 'SC078', 'Filosofía mexicana en sus hombres y en sus textos', 'Antonio Ibargüengoitia Chico', 'Scribd SC078.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (79, 'SC079', 'Cuentos de la Alhambra', 'Washington Irving', 'Scribd SC079.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (80, 'SC080', 'El fistol del diablo', 'Manuel Payno', 'Scribd SC080.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (81, 'SC081', 'El sitio de Querétaro', 'Sin autor', 'Scribd SC081 “SIN AUTOR”. No compiler identified in sources checked — authorship unverified.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (82, 'SC082', 'México desde 1808 hasta 1867', 'Francisco de Paula Arrangoiz y Berzábal', 'Scribd SC082.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (83, 'SC083', 'Cuentos', 'Hans Christian Andersen', 'Scribd SC083.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (84, 'SC084', 'El príncipe idiota', 'Fiódor Mijáilovich Dostoievski', 'Scribd SC084.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (85, 'SC085', 'Poema de Mio Cid', 'Anónimo (Sin autor in Scribd)', 'Scribd SC085 “SIN AUTOR”.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (86, 'SC086', 'Hamlet', 'William Shakespeare', 'Scribd SC086.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (87, 'SC087', 'Ariel', 'José Enrique Rodó', 'Scribd SC087.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (88, 'SC088', 'La Celestina', 'Fernando de Rojas', 'Scribd SC088.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (89, 'SC089', 'Historia de la conquista de México', 'Antonio de Solís y Rivadeneira', 'Scribd SC089.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (90, 'SC090', 'Escritos literarios', 'Francisco Zarco', 'Scribd SC090.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (91, 'SC091', 'Pequeñeces', 'Luis P. Coloma', 'Scribd SC091.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (92, 'SC092', 'Tomochic', 'Heriberto Frías', 'Scribd SC092.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (93, 'SC093', 'Artículos', 'Mariano José de Larra', 'Scribd SC093.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (94, 'SC094', 'Otelo', 'William Shakespeare', 'Scribd SC094.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (95, 'SC095', 'Textos escogidos', 'Enrique José Varona', 'Scribd SC095.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (96, 'SC096', 'Macbeth', 'William Shakespeare', 'Scribd SC096.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (97, 'SC097', 'Cuentos', 'Horacio Quiroga', 'Scribd SC097. Open Library: no. 97.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (98, 'SC098', 'Entremeses', 'Miguel de Cervantes Saavedra', 'Scribd SC098.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (99, 'SC099', 'La Araucana', 'Alonso de Ercilla', 'Scribd SC099. ELEM: no. 99, 1968.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (100, 'SC100', 'Obras completas', 'Sor Juana Inés de la Cruz', 'Scribd SC100.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (101, 'SC101', 'Cuentos del general', 'Vicente Riva Palacio', 'Scribd SC101.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (102, 'SC102', 'Poesía mexicana', 'Varios autores (sel. Francisco Montes de Oca)', 'Scribd SC102 “VARIOS AUTORES”. ELEM: selección de Francisco Montes de Oca, no. 102, 1968.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (103, 'SC103', 'Lectura en voz alta', 'Juan José Arreola', 'Scribd SC103.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (104, 'SC104', 'La gaviota', 'Fernán Caballero', 'Scribd SC104.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (105, 'SC105', 'La cartuja de Parma', 'Stendhal (Henri Beyle)', 'Scribd SC105.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (106, 'SC106', 'Los hermanos Karamazov', 'Fiódor Mijáilovich Dostoievski', 'Scribd SC106.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (107, 'SC107', 'Doña perfecta ; Misericordia', 'Benito Pérez Galdós', 'Scribd SC107 short title “DOÑA PERFECTA” only — expanded title followed from Porrúa/catalogues. Porrúa site; MARC (UJED, UABCS, La Salle; 1a ed. 1968); CiNii same.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (108, 'SC108', 'Crimen y castigo', 'Fiódor Mijáilovich Dostoievski', 'Scribd SC108.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (109, 'SC109', 'Figuras de la pasión del Señor', 'Gabriel Miró', 'Scribd SC109.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (110, 'SC110', 'La isla del tesoro', 'Robert Louis Stevenson', 'Scribd SC110.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (111, 'SC111', 'De la tierra a la luna', 'Julio Verne', 'Scribd SC111.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (112, 'SC112', 'Eugenia Grandet', 'Honoré de Balzac', 'Scribd SC112.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (113, 'SC113', 'Contrato social o Principios de derecho político', 'Jean-Jacques Rousseau', 'Scribd SC113.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (114, 'SC114', 'Veinte mil leguas de viaje submarino', 'Julio Verne', 'Scribd SC114.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (115, 'SC115', 'Motivos de Proteo', 'José Enrique Rodó', 'Scribd SC115.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (116, 'SC116', 'Viaje al centro de la tierra', 'Julio Verne', 'Scribd SC116.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (117, 'SC117', 'Episodios nacionales: Trafalgar', 'Benito Pérez Galdós', 'Scribd SC117. ELEM: no. 117, 1969.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (118, 'SC118', 'Pensativa', 'Jesús Goytortúa Santos', 'Scribd SC118.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (119, 'SC119', 'Cumbres borrascosas', 'Emily Brontë', 'Scribd SC119.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (120, 'SC120', 'Metafísica', 'Aristóteles', 'Scribd SC120.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (121, 'SC121', 'Cuentos de Grimm', 'Hermanos Grimm (Jacob y Wilhelm Grimm)', 'Scribd SC121 names only Wilhelm Karl Grimm — flagged: the volume is the brothers'' tales; Scribd names only Wilhelm.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (122, 'SC122', 'Cantares de gesta medievales', 'Manuel Alvar (sel.)', 'Scribd SC122. ELEM: no. 122, 1969.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (123, 'SC123', 'La isla misteriosa', 'Julio Verne', 'Scribd SC123.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (124, 'SC124', 'Tratados de lógica', 'Aristóteles', 'Scribd SC124.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (125, 'SC125', 'Tradiciones peruanas', 'Ricardo Palma', 'Scribd SC125.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (126, 'SC126', 'Mujercitas', 'Louisa May Alcott', 'Scribd SC126.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (127, 'SC127', 'David Copperfield', 'Charles Dickens', 'Scribd SC127 “DICKENS, CARLOS”.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (128, 'SC128', 'El escándalo', 'Pedro Antonio de Alarcón', 'Scribd SC128.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (129, 'SC129', 'Historia de los indios de la Nueva España', 'Toribio de Benavente Motolinía', 'Scribd SC129.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (130, 'SC130', 'Episodios nacionales: El 19 de marzo y el 2 de mayo', 'Benito Pérez Galdós', 'Scribd SC130. ELEM: no. 130, 1979 (in one ELEM author list).', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (131, 'SC131', 'Amadís de Gaula', 'Anónimo (Sin autor in Scribd)', 'Scribd SC131 “SIN AUTOR”.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (132, 'SC132', 'Las almas muertas o Las aventuras de Chichikov', 'Nikolái Vasílievich Gógol', 'Scribd SC132.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (133, 'SC133', 'El retrato de Dorian Gray', 'Oscar Wilde', 'Scribd SC133.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (134, 'SC134', 'El niño de la bola', 'Pedro Antonio de Alarcón', 'Scribd SC134.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (135, 'SC135', 'Sonatas de primavera', 'Ramón del Valle-Inclán', 'Scribd SC135. Only the Primavera sonata is named in Scribd; fuller “Sonatas” contents not verified.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (136, 'SC136', 'Las mil y una noches', 'Anónimo (Sin autor in Scribd)', 'Scribd SC136 “SIN AUTOR”.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (137, 'SC137', 'Cien mejores poesías de la lengua castellana', 'Sin autor (antología)', 'Scribd SC137 “SIN AUTOR”. ELEM image title: “Las cien mejores poesías de la lengua castellana”, 1970. Selector not identified in sources checked.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (138, 'SC138', 'Ivanhoe o El cruzado', 'Walter Scott', 'Scribd SC138.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (139, 'SC139', 'Las leyes', 'Platón', 'Scribd SC139.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (140, 'SC140', 'Aventuras de Robinson Crusoe', 'Daniel Defoe', 'Scribd SC140.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (141, 'SC141', 'Sus mejores páginas', 'José Martí', 'Scribd SC141.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (142, 'SC142', 'Confesiones', 'San Agustín', 'Scribd SC142.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (143, 'SC143', 'Historia de la antigua o Baja California', 'Francisco Javier Clavijero', 'Scribd SC143.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (144, 'SC144', 'Comedias: Tartufo ; El burgués gentilhombre ; El misántropo ; El enfermo imaginario', 'Molière (Jean-Baptiste Poquelin)', 'Scribd SC144 short title “COMEDIAS”. Contents from UJED/La Salle MARC, no. 144, 1970/1972, pról. Rafael Solana. Distinct from no. 149.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (145, 'SC145', 'La perfecta casada ; Cantar de los cantares ; Poesías originales', 'Fray Luis de León', 'Scribd SC145 short title “PERFECTA CASADA, LA”. Fuller title from UJED/ELEM shelf lists.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (146, 'SC146', 'Juárez, su obra y su tiempo', 'Justo Sierra', 'Scribd SC146.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (147, 'SC147', 'Eneida', 'Virgilio (Publio Virgilio Marón)', 'Scribd SC147. ELEM/UJED fuller contents: Eneida; Geórgicas; Bucólicas.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (148, 'SC148', 'Sor Juana Inés de la Cruz: ensayo de psicología', 'Ezequiel Adeodato Chávez', 'Scribd SC148.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (149, 'SC149', 'Comedias: El avaro ; Las preciosas ridículas ; El médico a la fuerza ; La escuela de las mujeres ; Las mujeres sabias', 'Molière (Jean-Baptiste Poquelin)', 'Scribd SC149 short title “COMEDIAS” (same short title as 144, different volume). Contents from UJED/La Salle MARC, no. 149, 1970, pról. Rafael Solana. One Ibero record erroneously repeats no. 144 contents — not followed.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (150, 'SC150', 'Historia de la conquista de México', 'William H. Prescott', 'Scribd SC150.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (151, 'SC151', 'Antigua poesía española lírica y narrativa, siglos XI–XIII', 'Manuel Alvar (pról. y sel.)', 'Scribd SC151. ELEM: pról./sel. Manuel Alvar López, no. 151, 1970.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (152, 'SC152', 'El príncipe', 'Nicolás Maquiavelo', 'Scribd SC152.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (153, 'SC153', 'Tabaré', 'Juan Zorrilla de San Martín', 'Scribd SC153. ELEM: estudio crítico de Raimundo Lazo, no. 153, 1970.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (154, 'SC154', 'La calandria', 'Rafael Delgado', 'Scribd SC154.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (155, 'SC155', 'El maravilloso viaje de Nils Holgersson', 'Selma Lagerlöf', 'Scribd SC155.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (156, 'SC156', 'Cuentos', 'E. T. A. Hoffmann (Ernest Theodor Amadeus Hoffmann)', 'Scribd SC156.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (157, 'SC157', 'Corazón: diario de un niño', 'Edmundo de Amicis', 'Scribd SC157.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (158, 'SC158', 'Episodios nacionales: Napoleón en Chamartín', 'Benito Pérez Galdós', 'Scribd SC158. ELEM: no. 158, 1970.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (159, 'SC159', 'Emilio o De la educación', 'Jean-Jacques Rousseau', 'Scribd SC159. Porrúa site also cites “Emilio… (Núm. 159)”.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (160, 'SC160', 'Quo vadis', 'Henryk Sienkiewicz', 'Scribd SC160 “SIENKIEWICZ, ENRIQUE”.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (161, 'SC161', 'Fabiola o La Iglesia de las catacumbas', 'Nicholas Wiseman', 'Scribd SC161.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (162, 'SC162', 'Don Álvaro o La fuerza del sino', 'Duque de Rivas (Ángel de Saavedra)', 'Scribd SC162.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (163, 'SC163', 'Vida y hechos de Estebanillo González', 'Anónimo (Sin autor in Scribd)', 'Scribd SC163 “SIN AUTOR”.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (164, 'SC164', 'Lecciones preliminares de filosofía', 'Manuel García Morente', 'Scribd SC164.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (165, 'SC165', 'Hernán Cortés', 'Carlos Pereyra', 'Scribd SC165.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (166, 'SC166', 'Episodios nacionales: Gerona y Cádiz', 'Benito Pérez Galdós', 'Scribd SC166. ELEM: no. 166, 1971.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (167, 'SC167', 'Didáctica magna', 'Juan Amós Comenio', 'Scribd SC167. Porrúa site also cites “Didáctica Magna… (Núm. 167)”.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (168, 'SC168', 'La vuelta al mundo en ochenta días', 'Julio Verne', 'Scribd SC168. UJED shelf note lists this no. also with “Las tribulaciones de un chino en China” — unverified expansion, not adopted in title.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (169, 'SC169', 'Don Segundo Sombra', 'Ricardo Güiraldes', 'Scribd SC169.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (170, 'SC170', 'Ben-Hur', 'Lew Wallace', 'Scribd SC170 “BEN HUR”.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (171, 'SC171', 'Plenitud ; Perlas negras ; Místicas ; Los jardines interiores ; El estanque de los lotos', 'Amado Nervo', 'Scribd SC171 short title “PLENITUD” only — expanded title from ELEM/MARC. ELEM: no. 171, 1971, pról. Ernesto Mejía Sánchez; Ibero/UJED MARC same contents.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (172, 'SC172', 'La vorágine', 'José Eustasio Rivera', 'Scribd SC172.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (173, 'SC173', 'El sí de las niñas ; La comedia nueva o El café ; La derrota de los pedantes ; Lección poética', 'Leandro Fernández de Moratín', 'Scribd SC173 short title “SI DE LAS NIÑAS, EL”. Fuller contents from UJED shelf list.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (174, 'SC174', 'Romancero viejo y tradicional', 'Manuel Alvar (sel.)', 'Scribd SC174. ELEM: sel./introd./trad. Manuel Alvar López, no. 174, 1971.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (175, 'SC175', 'La amada inmóvil ; Serenidad ; Elevación ; La última luna', 'Amado Nervo', 'Scribd SC175 short title “AMADA INMOVIL, LA”. Fuller title from ELEM (no. 175, 1971, pról. Ernesto Mejía Sánchez).', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (176, 'SC176', 'Los nueve libros de la historia', 'Heródoto', 'Scribd SC176. ELEM: introd. Edmundo O''Gorman, no. 176, 1971.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (177, 'SC177', 'Discurso del método ; Meditaciones metafísicas ; Reglas para la dirección del espíritu ; Principios de la filosofía', 'René Descartes', 'Scribd SC177 short title “DISCURSO DEL METODO”. Fuller contents from UJED shelf list.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (178, 'SC178', 'Los novios', 'Alessandro Manzoni', 'Scribd SC178 “MANZONI, ALEJANDRO”.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (179, 'SC179', 'La novela andina', 'Raimundo Lazo', 'Scribd SC179.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (180, 'SC180', 'Miguel Strogoff', 'Julio Verne', 'Scribd SC180.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (181, 'SC181', 'La ciudad antigua', 'Fustel de Coulanges (Numa Denis Fustel de Coulanges)', 'Scribd SC181.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (182, 'SC182', 'Guzmán de Alfarache', 'Mateo Alemán', 'Scribd SC182.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (183, 'SC183', 'Cinco semanas en globo', 'Julio Verne', 'Scribd SC183.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (184, 'SC184', 'El romanticismo', 'Raimundo Lazo', 'Scribd SC184.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (185, 'SC185', 'Fortunata y Jacinta', 'Benito Pérez Galdós', 'Scribd SC185. ELEM: no. 185, 1971.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (186, 'SC186', 'Un capitán de quince años', 'Julio Verne', 'Scribd SC186.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (187, 'SC187', 'Enciclopedia de las ciencias filosóficas', 'Georg Wilhelm Friedrich Hegel', 'Scribd SC187.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (188, 'SC188', 'El mártir del Gólgota', 'Enrique Pérez Escrich', 'Scribd SC188.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (189, 'SC189', 'Dos años de vacaciones', 'Julio Verne', 'Scribd SC189.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (190, 'SC190', 'El Ramayana', 'Valmiki', 'Scribd SC190. ELEM: no. 190, 1971.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (191, 'SC191', 'Del espíritu de las leyes', 'Montesquieu (Charles-Louis de Secondat)', 'Scribd SC191.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (192, 'SC192', 'Amalia', 'José Mármol', 'Scribd SC192.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (193, 'SC193', 'El cerro de las campanas', 'Juan Antonio Mateos', 'Scribd SC193.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (194, 'SC194', 'El paraíso perdido', 'John Milton', 'Scribd SC194. ELEM: no. 194, 1971.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (195, 'SC195', 'Razón y pasión de Sor Juana', 'Anita Arroyo', 'Scribd SC195.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (196, 'SC196', 'Viajes de Gulliver', 'Jonathan Swift', 'Scribd SC196.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (197, 'SC197', 'El sol de mayo', 'Juan Antonio Mateos', 'Scribd SC197. ELEM image title: “El sol de mayo: memorias de la intervención: novela histórica”.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (198, 'SC198', 'Musa callejera', 'Guillermo Prieto', 'Scribd SC198.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (199, 'SC199', 'Cárcel de amor', 'Diego de San Pedro', 'Scribd SC199.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (200, 'SC200', 'La grandeza mexicana', 'Bernardo de Balbuena', 'Scribd SC200. Open Library: no. 200, 1971. ELEM fuller contents: Grandeza mexicana; Fragmentos del Siglo de Oro; El Bernardo; Compendio apologético en alabanza de la poesía.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (201, 'SC201', 'La guerra y la paz', 'Lev Nikoláievich Tolstói', 'Scribd SC201.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (202, 'SC202', 'Obras poéticas', 'José de Espronceda', 'Scribd SC202. ELEM: no. 202, 1972.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (203, 'SC203', 'Crítica de la razón pura', 'Immanuel Kant', 'Scribd SC203 “KANT, MANUEL”.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (204, 'SC204', 'El libro de las tierras vírgenes', 'Rudyard Kipling', 'Scribd SC204.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (205, 'SC205', 'Ana Karenina', 'Lev Nikoláievich Tolstói', 'Scribd SC205.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (206, 'SC206', 'Teogonía', 'Hesíodo', 'Scribd SC206.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (207, 'SC207', 'La India literaria', 'Varios autores', 'Scribd SC207 “VARIOS AUTORES”.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (208, 'SC208', 'Los capítulos que se le olvidaron a Cervantes', 'Juan Montalvo', 'Scribd SC208.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (209, 'SC209', 'Las aventuras de Tom Sawyer', 'Mark Twain', 'Scribd SC209. ELEM: Porrúa (Sepan Cuantos…; 209), 1972, introd. Arturo Souto Alabarce.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (210, 'SC210', 'Narraciones extraordinarias', 'Edgar Allan Poe', 'Scribd SC210.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (211, 'SC211', 'Breve historia de la literatura italiana', 'Federico Ferro Gay', 'Scribd SC211.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (212, 'SC212', 'Fundamentación de la metafísica de las costumbres', 'Immanuel Kant', 'Scribd SC212. Some booksellers add “Crítica de la razón práctica” as a second work — not verified from ELEM/MARC; not adopted.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (213, 'SC213', 'La hermana San Sulpicio', 'Armando Palacio Valdés', 'Scribd SC213.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (214, 'SC214', 'Tú eres la paz', 'Gregorio Martínez Sierra', 'Scribd SC214.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (215, 'SC215', 'Alicia en el país de las maravillas', 'Lewis Carroll', 'Scribd SC215.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (216, 'SC216', 'Martín Fierro', 'José Hernández', 'Scribd SC216.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (217, 'SC217', 'El modernismo: su filosofía, su estética y técnica', 'Arqueles Vela', 'Scribd SC217.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (218, 'SC218', 'El indio', 'Gregorio López y Fuentes', 'Scribd SC218.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (219, 'SC219', 'El Rabinal Achí', 'Luis Cardoza y Aragón (versión)', 'Scribd SC219. The work is the Maya-Quiché drama; Cardoza y Aragón is the modern version/editor — attribution, not original author.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (220, 'SC220', 'Sandokan', 'Emilio Salgari', 'Scribd SC220. ELEM image title: “Sandokan; La mujer del pirata”. Fuller contents not verified beyond Scribd short title.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (221, 'SC221', 'Hogar y patria', 'Juan de Dios Peza', 'Scribd SC221. ELEM: no. 221, 1972.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (222, 'SC222', 'A ninguna de las tres', 'Fernando Calderón', 'Scribd SC222.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (223, 'SC223', 'Flor de leyendas ; La sirena varada ; La dama del alba ; La barca sin pescador', 'Alejandro Casona', 'Scribd SC223 short title “FLOR DE LEYENDAS”. Fuller title from ELEM (no. 223, 1972, pról. Antonio Magaña Esquivel).', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (224, 'SC224', 'Recuerdos y esperanzas', 'Juan de Dios Peza', 'Scribd SC224. ELEM fuller contents: Recuerdos y esperanzas; Flores del alma y versos festivos.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (225, 'SC225', 'La regenta', 'Leopoldo Alas «Clarín»', 'Scribd SC225.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (226, 'SC226', 'Gertrudis Gómez de Avellaneda', 'Raimundo Lazo', 'Scribd SC226. Flag: Lazo is the author of the study; Avellaneda is the subject/poet studied, not the author of the volume.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (227, 'SC227', 'Cecilia Valdés', 'Cirilo Villaverde', 'Scribd SC227.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (228, 'SC228', 'Obras completas', 'San Juan de la Cruz', 'Scribd SC228. ELEM: no. 228, 1973.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (229, 'SC229', 'Cantigas de Santa María', 'Alfonso X el Sabio', 'Scribd SC229.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (230, 'SC230', 'Los oficios o Los deberes', 'Marco Tulio Cicerón', 'Scribd SC230.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (231, 'SC231', 'La casa de la Troya', 'Alejandro Pérez Lugín', 'Scribd SC231.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (232, 'SC232', 'Francisco I. Madero', 'Alfonso Taracena', 'Scribd SC232.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (233, 'SC233', 'Vida de Marcos de Obregón', 'Vicente Espinel', 'Scribd SC233.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (234, 'SC234', 'Tratado de la república', 'Marco Tulio Cicerón', 'Scribd SC234.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (235, 'SC235', 'Currito de la Cruz', 'Alejandro Pérez Lugín', 'Scribd SC235.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (236, 'SC236', 'Ismaelillo ; La Edad de Oro ; Versos sencillos', 'José Martí', 'Scribd SC236 short title “ISMAELILLO”. Fuller title from ELEM (no. 236, 1973, pról. Raimundo Lazo).', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (237, 'SC237', 'Corona de sombra', 'Rodolfo Usigli', 'Scribd SC237.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (238, 'SC238', 'La importancia de llamarse Ernesto', 'Oscar Wilde', 'Scribd SC238.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (239, 'SC239', 'Los piratas de la Malasia', 'Emilio Salgari', 'Scribd SC239. Note: “Los dos rivales; Los tigres de la Malasia” is no. 242, not 239 — do not conflate.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (240, 'SC240', 'Odas y epodos', 'Horacio (Quinto Horacio Flaco)', 'Scribd SC240.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (241, 'SC241', 'Filosofía elemental', 'Jaime Balmes', 'Scribd SC241.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (242, 'SC242', 'Los dos rivales ; Los tigres de la Malasia', 'Emilio Salgari', 'Scribd SC242 short title “DOS RIVALES, LOS”. Fuller title from ELEM image title.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (243, 'SC243', 'Análisis de la expresión literaria', 'Arqueles Vela', 'Scribd SC243.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (244, 'SC244', 'Malvaloca', 'Serafín Álvarez Quintero', 'Scribd SC244 names Serafín only. Flag: Malvaloca is by the Hermanos Álvarez Quintero (Serafín y Joaquín); Scribd names Serafín only.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (245, 'SC245', 'La expedición de los diez mil', 'Jenofonte', 'Scribd SC245.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (246, 'SC246', 'Prolegómenos a toda metafísica del porvenir', 'Immanuel Kant', 'Scribd SC246.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (247, 'SC247', 'Gil Blas de Santillana', 'Alain-René Le Sage', 'Scribd SC247.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (248, 'SC248', 'Odas', 'Píndaro', 'Scribd SC248.', 0);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (249, 'SC249', 'Otra vez el diablo ; Nuestra Natacha ; Prohibido suicidarse en primavera ; Los árboles mueren de pie', 'Alejandro Casona', 'Scribd SC249 short title “OTRA VEZ EL DIABLO” only — expanded title from ELEM/MARC. ELEM: no. 249, 1973, pról. Antonio Magaña Esquivel; UAM/UJED MARC same.', 1);
INSERT INTO books (number, code, title, author, note, flagged) VALUES (250, 'SC250', 'Desolación', 'Gabriela Mistral', 'Scribd SC250.', 0);

-- ------------------------------------------------------------
-- Example queries
-- ------------------------------------------------------------
-- All books in order:
--   SELECT number, code, title, author FROM books ORDER BY number;
--
-- Search by title or author:
--   SELECT * FROM books WHERE title LIKE '%Quijote%';
--   SELECT * FROM books WHERE author LIKE '%Cervantes%';
--
-- Only the flagged entries (39):
--   SELECT * FROM books WHERE flagged = 1 ORDER BY number;
--
-- Count check — should return 250:
--   SELECT COUNT(*) FROM books;
