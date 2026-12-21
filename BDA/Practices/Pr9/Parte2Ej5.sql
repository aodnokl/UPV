CREATE OR REPLACE TRIGGER jugador_rg4
BEFORE INSERT OR UPDATE OF id, codeq ON JUGADOR
FOR EACH ROW
DECLARE
    v_sexo     PARTICIPANTE.sexo%TYPE;
    v_pais_nac PARTICIPANTE.pais_nac%TYPE;
    v_pais_eq  EQUIPO.codpais%TYPE;
BEGIN

    -- 1. Obtener sexo y país de nacimiento del participante :NEW.id
    SELECT sexo, pais_nac
    INTO v_sexo, v_pais_nac
    FROM PARTICIPANTE
    WHERE id = :NEW.id;

    -- 2. Obtener el país del equipo :NEW.codeq
    SELECT codpais
    INTO v_pais_eq
    FROM EQUIPO
    WHERE codeq = :NEW.codeq;

    -- 3. Si no se cumple RG4, RAISE_APPLICATION_ERROR(-20201, ...)
    IF v_sexo IS NULL OR LOWER(v_sexo) <> 'masculino' THEN
        RAISE_APPLICATION_ERROR(
            -20201,
            'RG4 violada: el participante ' || :NEW.id || ' no es de sexo masculino.'
        );
    END IF;

    IF v_pais_nac IS NULL OR v_pais_eq IS NULL OR v_pais_nac <> v_pais_eq THEN
        RAISE_APPLICATION_ERROR(
            -20201,
            'RG4 violada: el país de nacimiento (' || NVL(v_pais_nac, 'NULL') ||
            ') no coincide con el país del equipo (' || NVL(v_pais_eq, 'NULL') || ').'
        );
    END IF;
END;
/

-- Comprabaciones

-- 1. Esperado: ORA-20201 (participante femenino)
INSERT INTO JUGADOR VALUES ('ESP00002', 30, 'ESP', 1.80, 'BAS');

-- 2. Esperado: ORA-20201 (nacido en USA)
INSERT INTO PARTICIPANTE (id, nombre, pais_nac, sexo)
VALUES ('ESP00015', 'Pau Prueba', 'USA', 'masculino');

INSERT INTO JUGADOR VALUES ('ESP00015', 30, 'ESP', 2.00, 'ALE');
ROLLBACK;

-- 3. Esperado: ORA-20201 (el jugador no es de USA)
UPDATE JUGADOR
SET codeq = 'USA'
WHERE id = 'ESP00004';
ROLLBACK;

-- 4. Esperado: Correcto (después, ROLLBACK)
INSERT INTO JUGADOR VALUES ('ESP00001', 30, 'ESP', 1.95, 'ALE');
ROLLBACK;


-- PREGUNTAS 

-- 1. ¿Por qué el disparador consulta PARTICIPANTE y EQUIPO sin provocar el error de tabla mutante?
--    Porque el error de tabla mutante (ORA-04091) se produce cuando un disparador de fila
--    lee o modifica la misma tabla que está mutando la sentencia DML en curso (JUGADOR).
--    Aquí solo se consultan PARTICIPANTE y EQUIPO, que no están en estado de mutación.

-- 2. ¿Por qué es BEFORE y de fila? ¿Funcionaría como AFTER?
--    Es de fila (FOR EACH ROW) porque necesita los valores concretos de cada registro
--    afectado (:NEW.id y :NEW.codeq). Es BEFORE para abortar la operación antes de escribir
--    o ejecutar disparadores AFTER posteriores sobre datos inválidos. Como AFTER EACH ROW
--    podría rechazar igualmente con RAISE_APPLICATION_ERROR, pero es peor práctica porque
--    hace trabajo previo innecesario.

-- 3. Compara este disparador con el paso 2 del procedimiento alta_jugador. ¿Sigue siendo útil el procedimiento?
--    El disparador garantiza la regla RG4 de forma centralizada en la BD para cualquier
--    INSERT o UPDATE, mientras que el procedimiento encapsulaba la lógica de alta a nivel
--    de aplicación/flujo. Sigue siendo útil para operaciones compuestas, parámetros de salida,
--    control transaccional o mensajes más amigables, aunque ya no sustituye a la restricción.