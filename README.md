\\# Prácticas 4 y 5: DDL, DML e Integridad Referencial — Farmacia VitalMed







\\\* \\\*\\\*Unidad de Aprendizaje:\\\*\\\* Bases de Datos — ESCOM (IPN)



\\\* \\\*\\\*Equipo:\\\*\\\*



\&#x20; \\\* Malagon Granados Rene Alejandro



\&#x20; \\\* Martinez Vazquez Alejandra



\&#x20; \\\* Valdez Adame Naxxini Giovani







\\## Estructura del repositorio



\\\* `compose.yaml`: Contenedor PostgreSQL 16 con inicialización automática de esquema y datos.



\\\* `sql/01\\\_ddl\\\_esquema.sql`: Creación de las 16 tablas, llaves primarias, foráneas, `CHECK`, `UNIQUE` y vista `v\\\_venta\\\_total`.



\\\* `sql/02\\\_alter\\\_e\\\_indices.sql`: Modificaciones estructurales (`ALTER TABLE`) e índices (`CREATE INDEX`).



\\\* `sql/03\\\_dml\\\_datos.sql`: Poblado inicial (`INSERT INTO`) de las 16 entidades y relaciones.



\\\* `sql/04\\\_integridad\\\_y\\\_dml.sql`: Operaciones `UPDATE`, `DELETE`, pruebas de integridad referencial (`CASCADE` y `RESTRICT`) y consultas `SELECT`.



\\\* `evidencias/`: Capturas de pantalla del diagrama relacional y ejecución en pgAdmin 4.







\\## Ejecución rápida



```bash



docker compose up -d



