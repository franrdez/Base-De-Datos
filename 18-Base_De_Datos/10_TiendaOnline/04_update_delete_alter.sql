USE TiendaOnline;

-- UPDATE
UPDATE productos
SET precio = 800
WHERE id_producto = 1;

-- DELETE
DELETE FROM detalle_pedido
WHERE id_detalle = 2;

-- ALTER TABLE
ALTER TABLE categorias
ADD descripcion VARCHAR(100);
