/*Inicio implícito de transacción*/ 

-- Se ejecuta y queda pendiente dentro de la transacción actual.
INSERT INTO profesor (cod_pro, nombre) 
VALUES ('JR', 'Juan Ruiz');

-- Falla con un error de violación de clave primaria porque ya existia el JR
INSERT INTO profesor (cod_pro, nombre)  
VALUES ('JR', 'Javier Pérez'); 

COMMIT;

-- Por atomicidad (todo o nada) no se han insertado ninguna de las inserciones
-- Se ha comprobado en el modo INMEDIATE 
-- Si fuese el modo DEFERRABLE entonces no habria problema con la segunda insercion

SELECT * FROM PROFESOR;