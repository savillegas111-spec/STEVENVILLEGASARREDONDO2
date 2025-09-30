escuela_de_idiomasestadoestadoescuela_de_idiomas 

CREATE TABLE alumnos(# se crea tabla de datos alumnos, ingresar datos de los alumnos.
DNI_ALUMNO INT(10) NOT NULL PRIMARY KEY,# se solicita ingresar el DNI del alumno, y se crea yave primaria para identificar los estudiantes
NOMBRE_COMPLETO VARCHAR (40) NOT NULL,# se solicita ingresar el nombre completo del estudiante inscrito.
EDAD INT(2) NOT NULL,# se solicita ingresar la edad cumplida del estudiante inscrito.
TELEFONO INT(10) NOT NULL,# se solicita ingresar el numero de telefono de contacto del estudiante inscrito.
CORREO_ELECTRONICO VARCHAR(30)NOT NULL# se solicita ingresar el correo electronico de contacto del estudiante inscrito.
);

CREATE TABLE profesores(# se crea la tabla de datos profesores, ingresar datos de los profesores.
ID_PROFESORES INT(4) NOT NULL PRIMARY KEY AUTO_INCREMENT,# se crea una id unica para los profesores y se crea una yave primaria para identificar a los profesores.
NOMBRE_COMPLETO VARCHAR (40) NOT NULL,# se solicita ingresar el nombre completo de los profesores que van a trabajar en la escuela.
AÑOS_DE_EXPERIENCIA INT(2) NOT NULL# se solicita a cada profesor ingresar los años de experiencia laboral en idiomas.
);

CREATE TABLE estado(# se crea tabla de datos estado, se solicita la asistencia del estudiante a la escuela.
ID_ESTADO INT(4) NOT NULL PRIMARY KEY AUTO_INCREMENT,# se crea una id unica para la tabla estado, y se crea una yave primaria para idendificarla.
AUSENTE VARCHAR(25) NOT NULL,# se solicita ingresar que el estudiante no asistio a la escuela.
PRESENTE VARCHAR(25) NOT NULL,# se solicita ingresar que el estudiante si asistio a la escuela.
DNI_ALUMNO INT(4) NOT NULL,# se crea una yave foranea para llamar a DNI_alumnos a la tabla estado.
    FOREIGN KEY (dni_alumno) REFERENCES alumnos(dni_alumno)
);

CREATE TABLE escuela(# se crea tabla de datos escuela, solicita varios datos del alumno.
ID_ESCUELA INT(4) NOT NULL PRIMARY KEY AUTO_INCREMENT,# se crea una id unica para la tabla escuela, y se crea una yave primaria para idendificarla.
ASISTENCIA VARCHAR(25) NOT NULL,# se solicita la asistencia del estidiante a la escuela.
FECHA DATETIME(5) NOT NULL,# se solicita ingresar la fecha de asistencia del estudiante a la escuela.
HORA TIME(6) NOT NULL,# se solicicta ingresar la hora de la asistencia del estudiante a la escuela
DNI_ALUMNO INT(4) NOT NULL,# se crea yave foranea de id_alumnos para identificar datos.
ID_ESTADO INT(4) NOT NULL,# se crea yave foranea de id_estado para identificar datos.
ID_CURSO INT(4) NOT NULL,# se crea yave foranea de id_curso para identificar datos.
    FOREIGN KEY (dni_alumno) REFERENCES alumnos(dni_alumno),
    FOREIGN KEY (id_estado) REFERENCES estado(id_estado)
);


CREATE TABLE idiomas(# se crea tabla de datos idiomas, solicita ingresar idiomas que se dictan en la escuela.
ID_IDIOMAS INT(4) NOT NULL PRIMARY KEY AUTO_INCREMENT,# se crea una id unica para la tabla idiomas, y se crea una yave primaria para idendificarla.
INGLES VARCHAR(40) NOT NULL,# se ingresa el idioma ingles, que se dictara en el curso.
FRANCES VARCHAR(40) NOT NULL,# se ingresa el idioma frances, que se dictara en el curso.
PORTUGUES VARCHAR(40) NOT NULL,# se ingresa el idioma portugues, que se dictara en el curso.
ITALIANO VARCHAR(40) NOT NULL,# se ingresa el idioma italiano, que se dictara en el curso.
ID_PROFESORES INT(4) NOT NULL,# se crea yave foranea de id_estado para identificar datos.
ID_NIVEL INT(4) NOT NULL,# se crea yave foranea de id_estado para identificar datos.
ID_HORARIO INT (4) NOT NULL,# se crea yave foranea de id_estado para identificar datos.
    FOREIGN KEY (id_profesores) REFERENCES profesores(id_profesores)
);


CREATE TABLE nivel(# se crea tabla de datos nivel, solicita ingresar nivel del curso que se dictara.
ID_NIVEL INT(4) NOT NULL PRIMARY KEY AUTO_INCREMENT,# se crea una id unica para la tabla nivel, y se crea una yave primaria para idendificarla.
BASICO VARCHAR(40) NOT NULL,# se ingresa nivel basico, que se dictara en los cursos.
INTERMEDIO VARCHAR(40) NOT NULL,# se ingresa nivel intermedio, que se dictara en los cursos.
AVANZADO VARCHAR(40) NOT NULL,# se ingresa nivel avanzado, que se dictara en los cursos.
ID_IDIOMAS INT(4) NOT NULL,# se crea yave foranea de id_idiomas para identificar datos.
    FOREIGN KEY (id_idiomas) REFERENCES idiomas(id_idiomas)
);

CREATE TABLE horario(# se crea tabla de datos horario, solicita ingresar nivel del curso que se dictara.
ID_HORARIO INT(4) NOT NULL PRIMARY KEY AUTO_INCREMENT,# se crea una id unica para la tabla horario, y se crea una yave primaria para idendificarla.
MAÑANA  VARCHAR(25) NOT NULL,# se ingresa el horario de la mañana, para los horarios de los cursos.
TARDE  VARCHAR(25) NOT NULL,# se ingresa el horario de la tarde, para los horarios de los cursos.
NOCHE  VARCHAR(25) NOT NULL,# se ingresa el horario de la noche, para los horarios de los cursos.
ID_PROFESORES INT(4) NOT NULL,# se crea yave foranea de id_profesores para identificar datos.
ID_IDIOMAS INT(4) NOT NULL,# se crea yave foranea de id_idiomas para identificar datos.
ID_CURSO INT(4) NOT NULL,# se crea yave foranea de id_curso para identificar datos.
    FOREIGN KEY (id_profesores) REFERENCES profesores(id_profesores),
    FOREIGN KEY (id_idiomas) REFERENCES idiomas(id_idiomas)
);

CREATE TABLE curso(# se crea tabla de datos curso, solicita ingresar nivel del curso que se dictara.
ID_curso INT(4) NOT NULL PRIMARY KEY AUTO_INCREMENT,# se crea una id unica para la tabla horario, y se crea una yave primaria para idendificarla.
precio_mensual DECIMAL(65) NOT NULL,# se solicita ingresar el precio mensual de los cursos que se van a dictar.
id_idiomas INT(4) NOT NULL,# se crea yave foranea de id_idiomas para identificar datos.
id_profesores INT(4) NOT NULL,# se crea yave foranea de id_profesores para identificar datos.
id_nivel INT(4) NOT NULL,# se crea yave foranea de id_nivel para identificar datos.
id_horario INT(4) NOT NULL,# se crea yave foranea de id_horario para identificar datos.
    FOREIGN KEY (id_idiomas) REFERENCES idiomas(id_idiomas),
    FOREIGN KEY (id_nivel) REFERENCES nivel(id_nivel),
    FOREIGN KEY (id_horario) REFERENCES horario(id_horario),
    FOREIGN KEY (id_profesores) REFERENCES profesores(id_profesores)
);

ALTER TABLE escuela# se seleciona la tabla escuela.
    ADD CONSTRAINT fk_curso_escuela# se adiciona la yave foranea id_curso a la tabla escuela.
    FOREIGN KEY (id_curso)#se crea una yave foranea de id_curso.
    REFERENCES curso(id_curso);# se toma como referencia la tabla curso para adicionar la yave foranea id_curso.
    
ALTER TABLE IDIOMAS# se seleciona la tabla idiomas.
    ADD CONSTRAINT fk_NIVEL_IDIOMAS# se adiciona la yave foranea id_nivel a la tabla idiomas.
    FOREIGN KEY (ID_NIVEL)#se crea una yave foranea de id_nivel.
    REFERENCES NIVEL(ID_NIVEL);# se toma como referencia la tabla idiomas para adicionar la yave foranea id_nivel.

ALTER TABLE IDIOMAS# se seleciona la tabla escuela.
    ADD CONSTRAINT fk_HORARIO_IDIOMAS# se adiciona la yave foranea id_nivel a la tabla idiomas.
    FOREIGN KEY (ID_HORARIO)#se crea una yave foranea de id_curso.
    REFERENCES HORARIO(ID_HORARIO);# se toma como referencia la tabla curso para adicionar la yave foranea.

ALTER TABLE HORARIO# se seleciona la tabla escuela.
    ADD CONSTRAINT fk_HORARIO_CURSO# se adiciona la yave foranea id_nivel a la tabla idiomas.
    FOREIGN KEY (ID_CURSO)#se crea una yave foranea de id_curso.
    REFERENCES CURSO(ID_CURSO);# se toma como referencia la tabla curso para adicionar la yave foranea.








