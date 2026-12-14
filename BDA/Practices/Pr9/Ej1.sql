CREATE OR REPLACE PROCEDURE listar_equipo (p_codeq IN EQUIPO.codeq%TYPE)
IS
    v_pais PAIS.nombre%TYPE;
BEGIN
    -- SELECT ... INTO debe devolver exactamente una fila
    SELECT p.nombre INTO v_pais
    FROM   EQUIPO e JOIN PAIS p ON p.codpais = e.codpais
    WHERE  e.codeq = p_codeq;

    DBMS_OUTPUT.PUT_LINE('Equipo ' || p_codeq || ' (' || v_pais || ')');

    FOR r IN (SELECT j.dorsal, pa.nombre, j.codpos, j.altura
              FROM   JUGADOR j
                     JOIN PARTICIPANTE pa ON pa.id = j.id
              WHERE  j.codeq = p_codeq
              ORDER  BY j.dorsal)
    LOOP
        DBMS_OUTPUT.PUT_LINE(LPAD(r.dorsal, 3) || ' ' || RPAD(r.nombre, 25) || r.codpos || ' ' || TO_CHAR(r.altura, '0.00'));
    END LOOP;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20100, 'No existe el equipo ' || p_codeq);
END;
/


EXECUTE LISTAR_EQUIPO('ESP')
EXECUTE LISTAR_EQUIPO('USA')
EXECUTE LISTAR_EQUIPO('FRA')




-- Parte 2 completar 
CREATE OR REPLACE PROCEDURE listar_equipo (p_codeq IN EQUIPO.codeq%TYPE)
IS
    v_pais PAIS.nombre%TYPE;
BEGIN
    -- SELECT ... INTO debe devolver exactamente una fila
    SELECT p.nombre INTO v_pais
    FROM   EQUIPO e JOIN PAIS p ON p.codpais = e.codpais
    WHERE  e.codeq = p_codeq;

    DBMS_OUTPUT.PUT_LINE('Equipo ' || p_codeq || ' (' || v_pais || ')');

    FOR r IN (SELECT j.dorsal, pa.nombre, j.codpos, j.altura
              FROM   JUGADOR j
                     JOIN PARTICIPANTE pa ON pa.id = j.id
              WHERE  j.codeq = p_codeq
              ORDER  BY j.dorsal)
    LOOP
        DBMS_OUTPUT.PUT_LINE(LPAD(r.dorsal, 3) || ' ' || RPAD(r.nombre, 25) || r.codpos || ' ' || TO_CHAR(r.altura, '0.00'));
    END LOOP;

    -- Nueva parte completada 
    DBMS_OUTPUT.PUT_LINE('Staff técnico:');

    FOR s IN (SELECT pa.nombre, RTRIM(pos.descripcion) AS descripcion
              FROM   STAFF_TECNICO st
                     JOIN PARTICIPANTE pa ON pa.id = st.id
                     JOIN POSICION pos ON pos.codpos = st.codpos
              WHERE  st.codeq = p_codeq
              ORDER  BY pa.nombre)
    LOOP
        DBMS_OUTPUT.PUT_LINE('  ' || RPAD(s.nombre, 25) || ' - ' || s.descripcion);
    END LOOP;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20100, 'No existe el equipo ' || p_codeq);
END;
/


