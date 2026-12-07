-- ============================================================================
-- PRÁCTICA 5: INTEGRIDAD REFERENCIAL, UPDATE, DELETE Y CONSULTAS BÁSICAS
-- ============================================================================

-- 1. UPDATE válido: actualizar stock tras recepción de mercancía y estado de orden
UPDATE almacena
SET cantidad = cantidad + 30
WHERE id_sucursal = 1 AND id_medicamento = 102;

UPDATE orden_reposicion
SET estado = 'Recibida'
WHERE id_orden = 701;

-- 2. Prueba de ON UPDATE CASCADE y ON DELETE CASCADE (con registro temporal)
INSERT INTO persona (id_persona, nombre_pila, ap_paterno, ap_materno, telefono)
VALUES (99, 'Prueba', 'Cascada', 'Temp', '5599999999');

INSERT INTO paciente (id_persona, fecha_nac)
VALUES (99, '2000-01-01');

INSERT INTO alergia_paciente (id_persona, alergia)
VALUES (99, 'Latex');

-- Al actualizar id_persona en PERSONA, se actualiza en cascada en PACIENTE y ALERGIA_PACIENTE
UPDATE persona SET id_persona = 100 WHERE id_persona = 99;
SELECT * FROM alergia_paciente WHERE id_persona = 100;

-- Al eliminar id_persona = 100 en PERSONA, se eliminan en cascada sus filas hijas
DELETE FROM persona WHERE id_persona = 100;

-- 3. Pruebas de restricciones (bloqueadas por PostgreSQL y capturadas en consola)
DO $$
BEGIN
    INSERT INTO medicamento (id_medicamento, nombre, marca, caducidad, tipo_venta, costo)
    VALUES (999, 'Clonazepam 2mg', 'Roche', '2027-05-01', 'Controlado', 280.00);
EXCEPTION WHEN check_violation THEN
    RAISE NOTICE 'PRUEBA 1 OK (CHECK bloqueado): %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO venta (id_venta, fecha, id_empleado)
    VALUES (999, CURRENT_TIMESTAMP, 999);
EXCEPTION WHEN foreign_key_violation THEN
    RAISE NOTICE 'PRUEBA 2 OK (FOREIGN KEY bloqueada): %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO receta (folio, id_venta, id_doctor, id_paciente, fecha_emision)
    VALUES ('REC-DUP', 502, 4, 1, '2026-11-10');
EXCEPTION WHEN unique_violation THEN
    RAISE NOTICE 'PRUEBA 3 OK (UNIQUE 1:1 bloqueada): %', SQLERRM;
END $$;

DO $$
BEGIN
    DELETE FROM sucursal WHERE id_sucursal = 1;
EXCEPTION WHEN foreign_key_violation THEN
    RAISE NOTICE 'PRUEBA 4 OK (ON DELETE RESTRICT en sucursal bloqueado): %', SQLERRM;
END $$;

-- 4. Consultas SELECT de comprobación
SELECT * FROM v_venta_total ORDER BY id_venta;

SELECT s.nombre AS sucursal, m.nombre AS medicamento, a.cantidad, a.stock_minimo
FROM almacena a
JOIN sucursal s ON a.id_sucursal = s.id_sucursal
JOIN medicamento m ON a.id_medicamento = m.id_medicamento
ORDER BY s.id_sucursal, m.id_medicamento;