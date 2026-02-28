/* ===========================
   CASO 4 - INFORMES (FIX)
   =========================== */




/* ========= INFORME 1 =========
   Como no existe MONTO_IMPUESTOS ni BONO_JEFATURA en tu MECANICO,
   simulamos impuesto como 3% del sueldo.
*/

SELECT
    m.id_mecanico                                  AS "ID MECANICO",
    TRIM(m.nombre || ' ' || m.apellido)            AS "NOMBRE MECANICO",
    m.sueldo                                       AS "SALARIO",
    ROUND(m.sueldo * 0.03)                         AS "IMPUESTO ACTUAL",
    ROUND(ROUND(m.sueldo * 0.03) * 0.80)           AS "IMPUESTO REBAJADO",
    (m.sueldo - ROUND(ROUND(m.sueldo * 0.03) * 0.80)) AS "SUELDO CON REBAJA IMPUESTOS"
FROM mecanico m
WHERE ROUND(m.sueldo * 0.03) < 40000
ORDER BY
    ROUND(m.sueldo * 0.03) DESC,
    m.apellido ASC;
   



/* ========= INFORME 2 =========
   Como no existe ID_SUPERVISOR en tu MECANICO,
   dejamos SOLO el filtro por sueldo (entre 600.000 y 900.000).
*/

SELECT
    m.id_mecanico                                      AS "IDENTIFICADOR",
    TRIM(m.nombre || ' ' || m.apellido)                AS "MECANICO",
    m.sueldo                                           AS "SALARIO ACTUAL",
    ROUND(m.sueldo * 0.05)                             AS "AJUSTE",
    (m.sueldo + ROUND(m.sueldo * 0.05))                AS "SUELDO_REAJUSTADO"
FROM mecanico m
WHERE m.sueldo BETWEEN 600000 AND 900000
ORDER BY
    m.sueldo ASC,
    TRIM(m.nombre || ' ' || m.apellido) DESC;
