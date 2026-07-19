# Retail Project - Pre-entrega Esquema Base

Este repositorio contiene el script SQL necesario para inicializar y gestionar el esquema base de datos de un sistema retail. El diseño incluye el control de clientes, productos y la gestión de ventas, aplicando restricciones de integridad referencial y lógica de transacciones seguras.

## 📂 Contenido del Repositorio
* **`retail_project.sql`**: Archivo único que unifica las sentencias DDL (creación de estructuras) y DML (carga de datos iniciales y mantenimiento).

---

## 🛠️ Instrucciones de Ejecución

Para correr este proyecto en tu entorno local mediante **pgAdmin 4**, seguí estos pasos:

1. **Crear la Base de Datos:**
   * Abrí pgAdmin 4 y conectate a tu servidor de PostgreSQL.
   * Hacé clic derecho sobre la carpeta `Databases` -> `Create` -> `Database...`.
   * Nombrá a la base de datos exactamente como **`retail_project`** y guardá los cambios.

2. **Abrir la Herramientas de Consultas (Query Tool):**
   * Hacé clic derecho sobre la base de datos `retail_project` recién creada.
   * Seleccioná la opción **Query Tool** para abrir una nueva pestaña de consultas.

3. **Ejecutar el Script:**
   * Copiá todo el código contenido en el archivo `retail_project.sql` de este repositorio y pegalo en el editor de pgAdmin.
   * Presioná la tecla **F5** o hacé clic en el botón de ejecución (**Execute / Flash**) en la barra superior.

---

## 📊 Estructura del Diseño (Criterios de Aceptación)
* **DDL Organizado:** Creación jerárquica de tablas (`clientes`, `productos` y por último `ventas`) para respetar las claves foráneas (FK).
* **Restricciones de Integridad:** Se aplican tres restricciones `CHECK` para validar la edad mínima de los clientes (>=18), precios/stock positivos y cantidades de ventas válidas.
* **Carga Segura (Transacciones):** La inserción de los 5 registros iniciales por tabla se encuentra protegida dentro de un bloque controlado `BEGIN ... COMMIT`.
* **Mantenimiento Preciso:** Demostración de sentencias `UPDATE` masivas y `DELETE` específicos utilizando la cláusula `WHERE` para evitar la alteración accidental de datos.
