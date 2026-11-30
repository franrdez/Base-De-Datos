USE PedidosComidaRapida;

-- UPDATE
UPDATE productos
SET precio = 7.00
WHERE id_producto = 1;

-- DELETE
DELETE FROM pedidos
WHERE id_pedido = 3;

-- ALTER TABLE
ALTER TABLE clientes
ADD direccion VARCHAR(100);
