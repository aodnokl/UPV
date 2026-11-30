DELETE FROM profesor WHERE cod_pro = 'XX';
COMMIT;



--   e) Sí, el sistema mantiene la propiedad de persistencia de las transacciones porque:
--      - Con COMMIT: al confirmar la inserción de Ana ('XX') y cerrar SQL Developer a la fuerza,
--        el cambio se mantuvo al volver a conectarse, demostrando que las operaciones confirmadas
--        quedan guardadas de forma permanente.
--
--      - Sin COMMIT: al borrar a Ana sin confirmar y matar SQL Developer, la sesión cayó sin
--        completarse y Oracle deshizo automáticamente el borrado (ROLLBACK implícito), por lo que
--        Ana seguía en la tabla al reconectarse, probando que los cambios no confirmados no persisten.