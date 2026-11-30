-- t1: bloquea la fila 'LMH' de PROFESOR
UPDATE profesor
SET telefono = '5000'
WHERE cod_pro = 'LMH';

-- (Espera a que T1 quede bloqueada en t2)

-- t3: intenta modificar la fila 'BDA' de ASIGNATURA (provoca el interbloqueo ORA-00060)
UPDATE asignatura
SET prac = 2
WHERE cod_asg = 'BDA';




--   9) Se produce un bloqueo mortal (deadlock, error ORA-00060) porque T1 bloquea la fila 'BDA'
--      de ASIGNATURA (t0) y espera la fila 'LMH' de PROFESOR bloqueada por T2 (t2), mientras que T2
--      mantiene bloqueada 'LMH' (t1) y solicita 'BDA' bloqueada por T1 (t3). Oracle detecta el ciclo
--      de espera mutua y aborta la operación de una de las transacciones para romper el bloqueo.