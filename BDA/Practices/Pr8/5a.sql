SET CONSTRAINT ca_doc_prof DEFERRED;

UPDATE profesor 
SET cod_pro='JCR' 
WHERE cod_pro='JCC'; 


UPDATE docencia 
SET cod_pro='JCR' 
WHERE cod_pro='JCC'; 

COMMIT; 

-- Comprobar lo que ha pasado
SELECT * FROM profesor WHERE cod_pro = 'JCR';
SELECT * FROM docencia WHERE cod_pro = 'JCR';

-- Al ejecutar SET CONSTRAINT ca_doc_prof DEFERRED; dentro de la misma transacción antes de los dos UPDATE, 
-- la comprobación de CA_DOC_PROF se pospuso hasta el COMMIT;.
-- De este modo, ambas actualizaciones se ejecutaron sin error y la modificación de 
-- 'JCC' a 'JCR' quedó confirmada en PROFESOR y DOCENCIA.


