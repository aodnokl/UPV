-- t0: 
SELECT * FROM profesor;

-- t1: 
INSERT INTO profesor (cod_pro, nombre, telefono, cod_dep)
VALUES ('XX', 'Ana', NULL, 'DSIC');

-- t2: 
SELECT * FROM profesor;

-- t3: 
COMMIT;