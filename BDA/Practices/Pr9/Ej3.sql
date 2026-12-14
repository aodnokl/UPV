CREATE OR REPLACE PROCEDURE registrar_resultado (
    p_fase      IN CUADRO.fase%TYPE,
    p_local     IN CUADRO.local%TYPE,
    p_visitante IN CUADRO.visitante%TYPE,
    p_puntloc   IN CUADRO.puntloc%TYPE,
    p_puntvis   IN CUADRO.puntvis%TYPE
)
IS
BEGIN
    -- -20110: Alguna puntuación es nula o negativa
    IF p_puntloc IS NULL OR p_puntvis IS NULL OR p_puntloc < 0 OR p_puntvis < 0 THEN
        RAISE_APPLICATION_ERROR(-20110, 'Alguna puntuación es nula o negativa.');
    END IF;

    -- -20111: Empate (en baloncesto no existe el empate)
    IF p_puntloc = p_puntvis THEN
        RAISE_APPLICATION_ERROR(-20111, 'Empate: en baloncesto no existe el empate.');
    END IF;

    -- Actualizar el partido correspondiente en CUADRO
    UPDATE CUADRO
    SET    puntloc = p_puntloc,
           puntvis = p_puntvis
    WHERE  fase      = p_fase
      AND  local     = p_local
      AND  visitante = p_visitante;

    -- -20112: El partido no existe en el cuadro
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20112, 'El partido no existe en el cuadro.');
    END IF;
END;
/


EXEC registrar_resultado(1, 'ESP', 'USA', 85, 80);  -- Correcto
ROLLBACK;

EXEC registrar_resultado(1, 'ESP', 'USA', 80, 80);  -- Lanza ORA-20111
ROLLBACK;

EXEC registrar_resultado(1, 'ESP', 'USA', -5, 80);  -- Lanza ORA-20110
ROLLBACK;

EXEC registrar_resultado(1, 'USA', 'ESP', 85, 80);  -- Lanza ORA-20112 (el local es ESP)
ROLLBACK;