-- Sesión 2 — Pestaña labora 

-- t1:
UPDATE profesor
SET telefono = '2222'
WHERE cod_pro = 'LMH';

-- (Quedará bloqueada hasta que T1 ejecute COMMIT en t2)

-- t3:
COMMIT;



-- ¿Qué transacción ha tenido que esperar? ¿Cuándo se liberan los bloqueos?
  
--   8) En t1, T2 queda a la espera porque T1 mantiene un bloqueo exclusivo de escritura sobre la fila
--      modificada de Profesor. Al ejecutar COMMIT en t2, T1 libera su bloqueo y T2 puede completar
--      su actualización. Por tanto, ha tenido que esperar la transacción T2, y en Oracle los bloqueos
--      de escritura a nivel de fila se liberan cuando finaliza la transacción (mediante COMMIT o ROLLBACK).
