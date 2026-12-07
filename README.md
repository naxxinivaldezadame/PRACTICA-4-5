# Prácticas 4 y 5: DDL, DML e Integridad Referencial — Farmacia VitalMed

* **Unidad de Aprendizaje:** Bases de Datos — ESCOM (IPN)
* **Equipo:**
  * Malagon Granados Rene Alejandro
  * Martinez Vazquez Alejandra
  * Valdez Adame Naxxini Giovani

## Estructura del repositorio
* `compose.yaml`: Contenedor PostgreSQL 16 con inicialización automática de esquema y datos.
* `sql/01_ddl_esquema.sql`: Creación de las 16 tablas, llaves primarias, foráneas, `CHECK`, `UNIQUE` y vista `v_venta_total`.
* `sql/02_alter_e_indices.sql`: Modificaciones estructurales (`ALTER TABLE`) e índices (`CREATE INDEX`).
* `sql/03_dml_datos.sql`: Poblado inicial (`INSERT INTO`) de las 16 entidades y relaciones.
* `sql/04_integridad_y_dml.sql`: Operaciones `UPDATE`, `DELETE`, pruebas de integridad referencial (`CASCADE` y `RESTRICT`) y consultas `SELECT`.
* `evidencias/`: Capturas de pantalla del diagrama relacional y ejecución en pgAdmin 4.

## Ejecución rápida
```bash
docker compose up -d
