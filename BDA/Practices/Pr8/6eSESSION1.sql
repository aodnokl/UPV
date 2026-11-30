-- SESION 1

-- T0
SELECT distinct profesor.cod_pro;


-- T2
INSERT INTO PROFESOR (cod_pro, nombre, telefono, cod_dep)
VALUES ('PO1', 'Profesor Uno', '1111', 'DSIC');

-- T4
SELECT COUNT(*) AS num_profesores FROM profesor;

-- T5
COMMIT;

-- T10
SELECT COUNT(*) AS num_profesores FROM profesor;
