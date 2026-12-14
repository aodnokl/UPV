CREATE OR REPLACE FUNCTION num_jugadores (p_codeq IN EQUIPO.codeq%TYPE)
RETURN NUMBER
IS
    v_total NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO   v_total
    FROM   JUGADOR
    WHERE  codeq = p_codeq;

    RETURN v_total;
END;
/



CREATE OR REPLACE FUNCTION edad (p_fecha_nac IN DATE)
RETURN NUMBER
IS
BEGIN
    IF p_fecha_nac IS NULL THEN
        RETURN NULL;
    END IF;

    RETURN TRUNC(MONTHS_BETWEEN(SYSDATE, p_fecha_nac) / 12);
END;
/



SELECT e.codeq,
       num_jugadores(e.codeq) AS num_jugadores,
       ROUND(AVG(edad(pa.fecha_nac)), 1) AS edad_media
FROM   EQUIPO e
       LEFT JOIN JUGADOR j ON j.codeq = e.codeq
       LEFT JOIN PARTICIPANTE pa ON pa.id = j.id
GROUP  BY e.codeq
ORDER  BY e.codeq;