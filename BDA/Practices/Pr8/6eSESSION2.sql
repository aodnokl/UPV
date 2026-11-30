-- SESION 2

-- T1
SELECT COUNT(*) AS num_profesores FROM profesor;

-- T3: 
SELECT COUNT(*) AS num_profesores FROM profesor;

-- T6: 
SELECT COUNT(*) AS num_profesores FROM profesor;

-- T7: 
INSERT INTO profesor (cod_pro, nombre, telefono, cod_dep)
VALUES ('P02', 'Profesor Dos', '2222', 'DSIC');

-- T8:
SELECT COUNT(*) AS num_profesores FROM profesor;

-- T9:
ROLLBACK;

-- T11:
SELECT COUNT(*) AS num_profesores FROM profesor;





-- Por aislamiento y lectura consistente, cada sesión ve sus propios cambios sin confirmar pero no los de la otra t0–t4 y t6–t8 muestran N o N+1 según la sesión).
-- El COMMIT de la Sesión 1 t5 hace permanente su fila, mientras que el ROLLBACK de la Sesión 2 t9 deshace la suya.
-- En las consultas posteriores al cierre de las transacciones (t10 y t11), ambas sesiones ven el mismo total confirmado (N+1).
-- Así se comprueba que los cambios no confirmados quedan ocultos a otras sesiones y no provocan lecturas sucias.
-- Al finalizar, solo persiste en la base de datos la inserción confirmada por la Sesión 1.  