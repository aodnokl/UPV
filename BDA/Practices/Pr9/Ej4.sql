CREATE OR REPLACE PROCEDURE alta_jugador (
    p_id        IN PARTICIPANTE.id%TYPE,
    p_nombre    IN PARTICIPANTE.nombre%TYPE,
    p_fecha_nac IN PARTICIPANTE.fecha_nac%TYPE,
    p_codeq     IN EQUIPO.codeq%TYPE,
    p_dorsal    IN JUGADOR.dorsal%TYPE,
    p_altura    IN JUGADOR.altura%TYPE,
    p_codpos    IN JUGADOR.codpos%TYPE
)
IS
    v_codpais   EQUIPO.codpais%TYPE;
    v_count     NUMBER;
    v_sexo      PARTICIPANTE.sexo%TYPE;
    v_pais_nac  PARTICIPANTE.codpais%TYPE; -- Ajusta si la columna se llama distinto (p.ej. pais_nac / codpais)
BEGIN
    -- 1. Obtener el país del equipo (-20120 si no existe)
    BEGIN
        SELECT codpais
        INTO   v_codpais
        FROM   EQUIPO
        WHERE  codeq = p_codeq;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20120, 'No existe el equipo ' || p_codeq);
    END;

    -- 2. Si ya es jugador de algún equipo: error -20122
    SELECT COUNT(*)
    INTO   v_count
    FROM   JUGADOR
    WHERE  id = p_id;

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20122, 'El participante ' || p_id || ' ya es jugador de un equipo.');
    END IF;

    -- 3. Si es miembro del staff de otro equipo (RG3): error -20123
    -- (Sustituye STAFF / TABLA_STAFF por el nombre real de tu tabla de staff)
    SELECT COUNT(*)
    INTO   v_count
    FROM   STAFF
    WHERE  id = p_id
      AND  codeq <> p_codeq;

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20123, 'El participante ' || p_id || ' es miembro del staff de otro equipo.');
    END IF;

    -- 4. Comprobar si el dorsal ya está ocupado en ese equipo: error -20124
    SELECT COUNT(*)
    INTO   v_count
    FROM   JUGADOR
    WHERE  codeq  = p_codeq
      AND  dorsal = p_dorsal;

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20124, 'El dorsal ' || p_dorsal || ' ya está siendo utilizado en el equipo ' || p_codeq || ' y no puede repetirse.');
    END IF;

    -- 5. Comprobar que los datos del jugador son correctos
    -- Dorsal nulo o >= 100: error -20125
    IF p_dorsal IS NULL OR p_dorsal >= 100 THEN
        RAISE_APPLICATION_ERROR(-20125, 'El dorsal es obligatorio y debe ser menor que 100.');
    END IF;

    -- Altura de 3 metros o más (o nula / <= 0 según casos de prueba): error -20126
    IF p_altura IS NULL OR p_altura <= 0 OR p_altura >= 3 THEN
        RAISE_APPLICATION_ERROR(-20126, 'La altura debe ser mayor que 0 y menor de 3 metros.');
    END IF;

    -- Posición inexistente: error -20127
    -- (Ajusta POSICION / codpos si tu tabla o columna se llama distinto)
    SELECT COUNT(*)
    INTO   v_count
    FROM   POSICION
    WHERE  codpos = p_codpos;

    IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20127, 'La posición ' || p_codpos || ' no existe.');
    END IF;

    -- 6. Comprobar o insertar en PARTICIPANTE (RG4)
    BEGIN
        SELECT sexo, codpais
        INTO   v_sexo, v_pais_nac
        FROM   PARTICIPANTE
        WHERE  id = p_id;

        -- Si ya existe, debe ser masculino y del mismo país que el equipo
        -- (Comprueba si en tu BD sexo es 'masculino' o 'M'/'H')
        IF v_sexo <> 'masculino' OR v_pais_nac <> v_codpais THEN
            RAISE_APPLICATION_ERROR(-20121, 'El participante no cumple RG4 (debe ser masculino y del país del equipo).');
        END IF;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            INSERT INTO PARTICIPANTE (id, nombre, fecha_nac, sexo, codpais)
            VALUES (p_id, p_nombre, p_fecha_nac, 'masculino', v_codpais);
    END;

    -- 7. Insertar la fila en JUGADOR si todo lo anterior ha ido bien
    INSERT INTO JUGADOR (id, codeq, dorsal, altura, codpos)
    VALUES (p_id, p_codeq, p_dorsal, p_altura, p_codpos);
END;
/