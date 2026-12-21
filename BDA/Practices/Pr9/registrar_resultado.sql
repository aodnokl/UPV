CREATE OR REPLACE PROCEDURE registrar_resultado (
   p_fase      IN CUADRO.fase%TYPE,
   p_local     IN CUADRO.local%TYPE,
   p_visitante IN CUADRO.visitante%TYPE,
   p_puntloc   IN CUADRO.puntloc%TYPE,
   p_puntvis   IN CUADRO.puntvis%TYPE
) IS
BEGIN
 -- Comprobamos los posibles errores en los datos de entrada
    IF  p_puntloc < 0 THEN
         RAISE_APPLICATION_ERROR(-20110, 'La puntuación del equipo local no puede ser negativa. Puntuación: ' || TO_CHAR(p_puntloc));
    ELSIF p_puntvis <0 THEN
         RAISE_APPLICATION_ERROR(-20110, 'La puntuación del equipo visitante no puede ser negativa. Puntuación ' || TO_CHAR(p_puntvis));
    ELSIF  p_puntloc IS NULL  THEN     
        RAISE_APPLICATION_ERROR(-20110, 'La puntuación del equipo local no puede ser nula' );
    ELSIF p_puntvis IS NULL  THEN
         RAISE_APPLICATION_ERROR(-20110, 'La puntuación del equipo visitante no puede ser nula' );    
    ELSIF p_puntloc = p_puntvis THEN
      RAISE_APPLICATION_ERROR(-20111, 'En baloncesto no existe el empate');
    END IF;

    --Datos correctos, hacemos la operación

   UPDATE CUADRO
   SET    puntloc = p_puntloc,
          puntvis = p_puntvis
   WHERE  fase = p_fase
   AND    local = p_local
   AND    visitante = p_visitante;
   -- Si no hay filas afectadas, el partido no existe
   IF SQL%ROWCOUNT = 0 THEN
      RAISE_APPLICATION_ERROR(-20112, 'El partido no existe en el cuadro');
   END IF;
END;
/