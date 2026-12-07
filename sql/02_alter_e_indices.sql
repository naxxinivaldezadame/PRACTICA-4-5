-- ============================================================================
-- PRÁCTICA 4 (DDL): MODIFICACIÓN DE TABLAS (ALTER TABLE) E ÍNDICES
-- ============================================================================

-- 1. Agregar columnas nuevas con restricciones
ALTER TABLE persona
    ADD COLUMN correo VARCHAR(120) NULL,
    ADD CONSTRAINT uq_persona_correo UNIQUE (correo);

ALTER TABLE medicamento
    ADD COLUMN requiere_refrigeracion BOOLEAN NOT NULL DEFAULT FALSE;

-- 2. Agregar restricción CHECK sobre puestos válidos de empleados
ALTER TABLE empleado
    ADD CONSTRAINT ck_empleado_puesto
    CHECK (puesto IN ('Farmaceutico', 'Cajero', 'Encargado', 'Gerente'));

-- 3. Modificar longitud de tipo de dato en teléfono
ALTER TABLE persona
    ALTER COLUMN telefono TYPE VARCHAR(25);

-- 4. Crear índices para acelerar búsquedas frecuentes
CREATE INDEX idx_medicamento_marca ON medicamento (marca);
CREATE INDEX idx_venta_fecha ON venta (fecha);
CREATE INDEX idx_orden_estado ON orden_reposicion (estado);