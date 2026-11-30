/*Inicio implícito de transacción*/ 

SET CONSTRAINT cp_prof DEFERRED; 
INSERT INTO profesor (cod_pro, nombre)  
VALUES ('PG', 'Pepa Gómez'); 


INSERT INTO profesor (cod_pro, nombre)  
VALUES ('PG', 'Paca Gutiérrez'); 

COMMIT; 

-- Ninguna de las filas se ha insertado
-- Como el oracle ve que hay dos inserciones con la misma clave primaria las rechaza a las dos
-- Se ha comrobado en el modo DEFERRED
-- Volverá a comprobarse en modo IMMEDIATE (su estado inicial por defecto, INITIALLY IMMEDIATE).


SELECT * FROM PROFESOR;