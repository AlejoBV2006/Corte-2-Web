
CREATE TABLE "paises" (
  "codigo" INTEGER NOT NULL,
  "nombre" char(52) NOT NULL DEFAULT '',
  PRIMARY KEY ("codigo")
);

CREATE TABLE "facultades" (
  "codigo" SERIAL PRIMARY KEY,
  "nombre" varchar(255) DEFAULT NULL
);

CREATE TABLE "programas" (
  "codigo" SERIAL PRIMARY KEY,
  "nombre" varchar(255) DEFAULT NULL,
  "facultad" INTEGER NOT NULL,
  CONSTRAINT "programas_ibfk_1" FOREIGN KEY ("facultad") REFERENCES "facultades" ("codigo")
);

CREATE TABLE "periodos" (
  "codigo" SERIAL PRIMARY KEY,
  "nombre" varchar(255) DEFAULT NULL
);

CREATE TABLE "modalidades" (
  "codigo" SERIAL PRIMARY KEY,
  "nombre" varchar(255) DEFAULT NULL
);

CREATE TABLE "catedras" (
  "codigo" SERIAL PRIMARY KEY,
  "periodo" INTEGER DEFAULT NULL,
  "programa" INTEGER DEFAULT NULL,
  "nombre" varchar(250) DEFAULT NULL,
  "codigouniversidad" INTEGER DEFAULT NULL,
  "horasdocente" INTEGER DEFAULT NULL,
  "horasindependiente" INTEGER DEFAULT NULL,
  "creditos" INTEGER DEFAULT NULL,
  "modalidad" INTEGER DEFAULT NULL,
  "descripcion" TEXT DEFAULT NULL,
  "justificacion" TEXT DEFAULT NULL,
  "metodologia" TEXT DEFAULT NULL,
  "documentos" TEXT DEFAULT NULL,
  CONSTRAINT "catedras_ibfk_01" FOREIGN KEY ("periodo") REFERENCES "periodos" ("codigo"),
  CONSTRAINT "catedras_ibfk_03" FOREIGN KEY ("programa") REFERENCES "programas" ("codigo"),
  CONSTRAINT "catedras_ibfk_08" FOREIGN KEY ("modalidad") REFERENCES "modalidades" ("codigo")
);

CREATE TABLE "ciudades" (
  "codigo" SERIAL PRIMARY KEY,
  "nombre" char(35) NOT NULL DEFAULT '',
  "pais" INTEGER NOT NULL,
  CONSTRAINT "ciudades_ibfk_1" FOREIGN KEY ("pais") REFERENCES "paises" ("codigo")
);

CREATE TABLE "colores" (
  "codigo" SERIAL PRIMARY KEY,
  "nombre" varchar(255) DEFAULT NULL
);

CREATE TABLE "estadocivil" (
  "codigo" SERIAL PRIMARY KEY,
  "nombre" varchar(20) DEFAULT NULL
);

CREATE TABLE "generos" (
  "codigo" SERIAL PRIMARY KEY,
  "nombre" varchar(20) DEFAULT NULL
);

CREATE TABLE "tiposangre" (
  "codigo" SERIAL PRIMARY KEY,
  "nombre" varchar(10) DEFAULT NULL
);

CREATE TABLE "profesiones" (
  "codigo" SERIAL PRIMARY KEY,
  "nombre" varchar(255) DEFAULT NULL
);

CREATE TABLE "estudiantes" (
  "codigo" SERIAL PRIMARY KEY,
  "nombre1" varchar(255) DEFAULT NULL,
  "nombre2" varchar(255) DEFAULT NULL,
  "apellido1" varchar(255) DEFAULT NULL,
  "apellido2" varchar(255) DEFAULT NULL,
  "tiposangre" INTEGER DEFAULT NULL,
  "altura" DOUBLE PRECISION DEFAULT NULL,
  "peso" INTEGER DEFAULT NULL,
  "colorojos" INTEGER DEFAULT NULL,
  "fechanace" date DEFAULT NULL,
  "colorprefiere" INTEGER DEFAULT 0,
  "profesion" INTEGER DEFAULT 0,
  "nacionalidad" INTEGER DEFAULT NULL,
  "correo" varchar(255) DEFAULT NULL,
  "url" varchar(255) DEFAULT NULL,
  "foto" varchar(355) DEFAULT NULL,
  "celular" varchar(30) DEFAULT NULL,
  "estadocivil" INTEGER DEFAULT NULL,
  "ciudadtrabaja" INTEGER DEFAULT NULL,
  "observacion" TEXT DEFAULT NULL,
  CONSTRAINT "ref10" FOREIGN KEY ("ciudadtrabaja") REFERENCES "ciudades" ("codigo"),
  CONSTRAINT "ref11" FOREIGN KEY ("tiposangre") REFERENCES "tiposangre" ("codigo"),
  CONSTRAINT "ref12" FOREIGN KEY ("estadocivil") REFERENCES "estadocivil" ("codigo"),
  CONSTRAINT "ref3" FOREIGN KEY ("colorprefiere") REFERENCES "colores" ("codigo"),
  CONSTRAINT "ref6" FOREIGN KEY ("profesion") REFERENCES "profesiones" ("codigo"),
  CONSTRAINT "ref8" FOREIGN KEY ("nacionalidad") REFERENCES "paises" ("codigo"),
  CONSTRAINT "ref9" FOREIGN KEY ("colorojos") REFERENCES "colores" ("codigo")
);

CREATE TABLE "plataformas" (
  "codigo" SERIAL PRIMARY KEY,
  "nombre" varchar(20) DEFAULT NULL
);

CREATE TABLE "usuarios" (
  "codigo" SERIAL PRIMARY KEY,
  "identifica" varchar(50) DEFAULT NULL,
  "contrasena" varchar(255) DEFAULT NULL,
  "rol" INTEGER DEFAULT NULL,
  "nombre" varchar(150) DEFAULT NULL
);

CREATE TABLE "videojuegos" (
  "codigo" SERIAL PRIMARY KEY,
  "nombre" varchar(125) DEFAULT NULL,
  "plataforma" INTEGER DEFAULT NULL,
  "anyo" INTEGER DEFAULT NULL,
  "genero" INTEGER DEFAULT NULL,
  CONSTRAINT "vj1" FOREIGN KEY ("plataforma") REFERENCES "plataformas" ("codigo"),
  CONSTRAINT "vj2" FOREIGN KEY ("genero") REFERENCES "generos" ("codigo")
);

COMMIT;