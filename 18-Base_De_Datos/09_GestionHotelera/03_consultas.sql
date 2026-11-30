USE GestionHotelera;

-- =====================================================
-- CONSULTAS RESUELTAS
-- =====================================================

-- Consulta sencilla: Mostrar el número, el tipo y el precio por noche de todas las habitaciones.
SELECT numero, tipo, precio_noche
FROM habitaciones;

-- Consulta con JOIN: Mostrar el nombre del cliente, el número de habitación y la fecha de entrada.
SELECT clientes.nombre, habitaciones.numero, reservas.fecha_entrada
FROM reservas
JOIN clientes ON reservas.id_cliente = clientes.id_cliente
JOIN habitaciones ON reservas.id_habitacion = habitaciones.id_habitacion;

-- Consulta agrupada: Mostrar cuántas reservas tiene cada cliente.
SELECT id_cliente, COUNT(*) AS total_reservas
FROM reservas
GROUP BY id_cliente;

-- Consulta con campo calculado: Mostrar el tipo de habitación, su precio por noche y el precio para 3 noches.
SELECT tipo, precio_noche, precio_noche * 3 AS precio_tres_noches
FROM habitaciones;

-- =====================================================
-- ENUNCIADOS PARA EL ALUMNADO
-- =====================================================
-- 1. Mostrar las habitaciones de tipo Doble.
-- 2. Mostrar las habitaciones con precio superior a 100 euros.
-- 3. Mostrar los nombres de los clientes ordenados alfabéticamente.
-- 4. Mostrar el nombre del cliente y la fecha de salida de su reserva.
-- 5. Mostrar el nombre del cliente y el tipo de habitación reservada.
-- 6. Mostrar cuántas reservas hay en total.
-- 7. Mostrar cuántas habitaciones hay de cada tipo.
-- 8. Mostrar el precio medio por noche de las habitaciones.
-- 9. Mostrar el precio por noche y el precio para una semana.
-- 10. Mostrar el nombre del servicio y su precio con IVA del 21%.
