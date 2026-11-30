-- Sesión 1 — Pestaña labora

-- t0: 
UPDATE profesor
SET telefono = '1111'
WHERE cod_pro = 'LMH';

-- (Espera a ejecutar t1 en la Sesión 2)

-- t2: 
COMMIT;