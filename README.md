# Base de datos del sistema MURINUÑEZ

Práctica de la asignatura Herramientas de Programación, Universidad Técnica Estatal de Quevedo.

**Grupo 3:** Robinson Rodrigo Cando Moreno, Carlos José Carpio Mendoza y Ernesto Gregory Luna Mora

## Contenido

| Carpeta | Qué contiene |
|---|---|
| `1_Informe` | Informe en Word y pdf |
| `2_Scripts_SQL` | Scripts de PostgreSQL |
| `3_Diagramas` | Diagrama de clases (PlantUML), modelo entidad-relación (Visual Paradigm) y modelo físico (pgAdmin 4) |
| `4_Capturas_del_informe` | Capturas usadas en el informe |

## Orden para ejecutar los scripts

Crear primero la base `bd_murinunez` y ejecutar en el Query Tool de pgAdmin 4:

1. `script_murinunezgrp.sql`: tablas, claves primarias, claves foráneas y restricciones UNIQUE
2. `restricciones_checkgrp.sql`: restricciones CHECK
3. `datos_pruebagrp.sql`: registros de prueba
4. `diccionariomurinunez.sql`: descripciones y consulta del diccionario de datos
5. `comprobaciongrp.sql`: conteo de claves y restricciones
6. `pruebas_validaciongrp.sql`: pruebas de validación. Ejecutar una por una, porque las pruebas 4 a 8 deben dar error
