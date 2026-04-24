ROLLBACK; 

BEGIN;

ALTER TABLE facultades ALTER COLUMN nombre TYPE VARCHAR(100);
ALTER TABLE periodos ALTER COLUMN nombre TYPE VARCHAR(50);
ALTER TABLE modalidades ALTER COLUMN nombre TYPE VARCHAR(50);
ALTER TABLE profesiones ALTER COLUMN nombre TYPE VARCHAR(100);
ALTER TABLE programas ALTER COLUMN nombre TYPE VARCHAR(100);
ALTER TABLE ciudades ALTER COLUMN nombre TYPE VARCHAR(100);
ALTER TABLE catedras ALTER COLUMN nombre TYPE VARCHAR(100);
ALTER TABLE estudiantes ALTER COLUMN nombre1 TYPE VARCHAR(50);
ALTER TABLE estudiantes ALTER COLUMN apellido1 TYPE VARCHAR(50);

TRUNCATE TABLE "estudiantes" RESTART IDENTITY CASCADE;

-- 1. PAÍSES
INSERT INTO "paises" (codigo, nombre) VALUES 
(57, 'Colombia'), (54, 'Argentina'), (52, 'Mexico'), (34, 'España'),
(1, 'USA'), (55, 'Brasil'), (56, 'Chile'), (58, 'Venezuela'),
(51, 'Peru'), (33, 'Francia')
ON CONFLICT (codigo) DO NOTHING;

-- 2. FACULTADES
INSERT INTO "facultades" (codigo, nombre) VALUES 
(1, 'Ingenieria'), (2, 'Salud'), (3, 'Artes'), (4, 'Economia'), 
(5, 'Derecho'), (6, 'Educacion'), (7, 'Ciencias'), (8, 'Psicologia'), 
(9, 'Arq'), (10, 'Gastro')
ON CONFLICT (codigo) DO NOTHING;

-- 3. PERIODOS
INSERT INTO "periodos" (codigo, nombre) VALUES 
(1, '2024-1'), (2, '2024-2'), (3, '2025-1'), (4, '2025-2'),
(5, '2023-1'), (6, '2023-2'), (7, '2022-1'), (8, '2022-2'),
(9, '2021-1'), (10, '2021-2')
ON CONFLICT (codigo) DO NOTHING;

-- 4. MODALIDADES
INSERT INTO "modalidades" (codigo, nombre) VALUES 
(1, 'Presencial'), (2, 'Virtual'), (3, 'Hibrida'), (4, 'Distancia'),
(5, 'Nocturna'), (6, 'Sabatina'), (7, 'Intensiva'), (8, 'Becado'),
(9, 'Investig'), (10, 'Practica')
ON CONFLICT (codigo) DO NOTHING;

-- 5. PROFESIONES
INSERT INTO "profesiones" (codigo, nombre) VALUES 
(0, 'S/D'), (1, 'Ingeniero'), (2, 'Medico'), (3, 'Abogado'),
(4, 'Arq'), (5, 'Contador'), (6, 'Psicologo'), (7, 'Diseño'),
(8, 'Chef'), (9, 'DataSci'), (10, 'CyberSec')
ON CONFLICT (codigo) DO NOTHING;

-- 6. COLORES
INSERT INTO "colores" (codigo, nombre) VALUES 
(0, 'S/D'), (1, 'Azul'), (2, 'Negro'), (3, 'Rojo'), (4, 'Verde'),
(5, 'Blanco'), (6, 'Gris'), (7, 'Amarillo'), (8, 'Naranja'), (9, 'Morado')
ON CONFLICT (codigo) DO NOTHING;

-- 7. TIPOSANGRE
INSERT INTO "tiposangre" (codigo, nombre) VALUES 
(1, 'O+'), (2, 'A+'), (3, 'B+'), (4, 'AB+'), (5, 'O-'),
(6, 'A-'), (7, 'B-'), (8, 'AB-'), (9, 'S/D'), (10, 'Pend')
ON CONFLICT (codigo) DO NOTHING;

-- 8. PROGRAMAS
INSERT INTO "programas" (codigo, nombre, facultad) VALUES 
(1, 'Sistemas', 1), (2, 'Medicina', 2), (3, 'Derecho', 5),
(4, 'Admin', 4), (5, 'Diseño', 3), (6, 'Mate', 6),
(7, 'Fisica', 7), (8, 'Psico', 8), (9, 'Arq', 9), (10, 'Cocina', 10)
ON CONFLICT (codigo) DO NOTHING;

-- 9. CIUDADES
INSERT INTO "ciudades" (codigo, nombre, pais) VALUES 
(1, 'Cali', 57), (2, 'Bogota', 57), (3, 'Medellin', 57), (4, 'Baires', 54),
(5, 'CDMX', 52), (6, 'Madrid', 34), (7, 'NY', 1), (8, 'SaoPaulo', 55),
(9, 'Santiago', 56), (10, 'Paris', 33)
ON CONFLICT (codigo) DO NOTHING;

-- 10. CÁTEDRAS
INSERT INTO "catedras" (codigo, periodo, programa, nombre, codigouniversidad, creditos, modalidad) VALUES 
(1, 1, 1, 'SO', 25003, 3, 1),
(2, 1, 1, 'BD II', 25004, 4, 1),
(3, 2, 2, 'Anatomia', 12001, 5, 1),
(4, 2, 10, 'Cocina I', 98001, 3, 7),
(5, 3, 1, 'Seguridad', 25009, 4, 2),
(6, 1, 3, 'D. Romano', 30001, 2, 1),
(7, 4, 4, 'Macro', 40005, 3, 3),
(8, 2, 7, 'Mecanica', 70002, 4, 2),
(9, 5, 8, 'Psico I', 80003, 3, 1),
(10, 1, 9, 'Diseño I', 90001, 6, 1)
ON CONFLICT (codigo) DO NOTHING;

-- 11. ESTUDIANTES (Sin el ON CONFLICT problemático)
INSERT INTO "estudiantes" (nombre1, apellido1, tiposangre, nacionalidad, profesion, ciudadtrabaja, correo, colorprefiere) VALUES 
('Santiago', 'Bello', 1, 57, 10, 1, 'santi@linux.com', 2),
('Julian', 'Gomez', 2, 57, 1, 2, 'julian@mail.com', 1),
('Maria', 'Rodrig', 1, 54, 2, 4, 'maria@mail.ar', 5),
('Carlos', 'Sanz', 3, 52, 5, 5, 'carlos@mail.mx', 0),
('Elena', 'Mtnez', 4, 34, 4, 6, 'elena@mail.es', 3),
('John', 'Doe', 1, 1, 9, 7, 'john@mail.com', 1),
('Ana', 'Silva', 2, 55, 3, 8, 'ana@mail.br', 2),
('Luis', 'Torres', 5, 56, 8, 9, 'luis@mail.cl', 7),
('Sophie', 'Dubois', 6, 33, 7, 10, 'sophie@mail.fr', 9),
('Kevin', 'Mitnick', 1, 1, 10, 7, 'ghost@mail.com', 2);
COMMIT;