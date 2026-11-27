USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_datos_generales_transformados AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso
FROM datos_generales;

SELECT *
FROM vw_datos_generales_transformados;

SELECT COUNT(*) AS total_registros
FROM vw_datos_generales_transformados;

USE sistema_rendimiento_academico;

-- 1ra transformación
CREATE OR REPLACE VIEW vw_datos_generales_transformados AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso,

    CASE
        WHEN semestre LIKE '1%' THEN 1
        WHEN semestre LIKE '2%' THEN 2
        WHEN semestre LIKE '3%' THEN 3
        WHEN semestre LIKE '4%' THEN 4
        WHEN semestre LIKE '5%' THEN 5
        WHEN semestre LIKE '6%' THEN 6
        WHEN semestre LIKE '7%' THEN 7
        WHEN semestre LIKE '8%' THEN 8
        WHEN semestre LIKE '9%' THEN 9
        WHEN semestre LIKE '10%' THEN 10
        ELSE NULL
    END AS semestre_num

FROM datos_generales;

SELECT
    boleta,
    semestre,
    semestre_num
FROM vw_datos_generales_transformados;

SELECT COUNT(*) AS total_registros
FROM vw_datos_generales_transformados;


-- 2da transformación
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_datos_generales_transformados AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso,

    CASE
        WHEN semestre LIKE '1%' THEN 1
        WHEN semestre LIKE '2%' THEN 2
        WHEN semestre LIKE '3%' THEN 3
        WHEN semestre LIKE '4%' THEN 4
        WHEN semestre LIKE '5%' THEN 5
        WHEN semestre LIKE '6%' THEN 6
        WHEN semestre LIKE '7%' THEN 7
        WHEN semestre LIKE '8%' THEN 8
        WHEN semestre LIKE '9%' THEN 9
        WHEN semestre LIKE '10%' THEN 10
        ELSE NULL
    END AS semestre_num,

    CASE
        WHEN edad LIKE '18%' THEN 1
        WHEN edad LIKE '21%' THEN 2
        WHEN edad LIKE '24%' THEN 3
        WHEN edad LIKE '27%' THEN 4
        WHEN edad LIKE '30%' THEN 5
        WHEN edad LIKE '33%' THEN 6
        ELSE NULL
    END AS edad_rango_num

FROM datos_generales;

SELECT
    boleta,
    edad,
    edad_rango_num
FROM vw_datos_generales_transformados;

USE sistema_rendimiento_academico;


-- 3ra transformación
CREATE OR REPLACE VIEW vw_datos_generales_transformados AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso,

    CASE
        WHEN semestre LIKE '1%' THEN 1
        WHEN semestre LIKE '2%' THEN 2
        WHEN semestre LIKE '3%' THEN 3
        WHEN semestre LIKE '4%' THEN 4
        WHEN semestre LIKE '5%' THEN 5
        WHEN semestre LIKE '6%' THEN 6
        WHEN semestre LIKE '7%' THEN 7
        WHEN semestre LIKE '8%' THEN 8
        WHEN semestre LIKE '9%' THEN 9
        WHEN semestre LIKE '10%' THEN 10
        ELSE NULL
    END AS semestre_num,

    CASE
        WHEN edad LIKE '18%' THEN 1
        WHEN edad LIKE '21%' THEN 2
        WHEN edad LIKE '24%' THEN 3
        WHEN edad LIKE '27%' THEN 4
        WHEN edad LIKE '30%' THEN 5
        WHEN edad LIKE '33%' THEN 6
        ELSE NULL
    END AS edad_rango_num,

    CASE
        WHEN periodo_ingreso = '2022' THEN 2022
        WHEN periodo_ingreso = '2023' THEN 2023
        WHEN periodo_ingreso = '2024' THEN 2024
        WHEN periodo_ingreso = '2025' THEN 2025
        WHEN periodo_ingreso = '2026' THEN 2026
        ELSE NULL
    END AS periodo_ingreso_num

FROM datos_generales;

SELECT
    boleta,
    periodo_ingreso,
    periodo_ingreso_num
FROM vw_datos_generales_transformados;

-- 4ta transformación
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_rendimiento_academico_transformado AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso,

    q7_promedio,
    q8_materias_cursadas,
    q9_materias_reprobadas,
    q10_razon_reprobacion,
    q11_razon_continua_afecta,
    q12_asistencia,
    q13_frecuencia_ausencias,
    q14_razon_ausencia,
    q15_ausencias_afectan,
    q16_recuperar_clases,

    CASE
        WHEN q7_promedio = '6.0–6.9' THEN 1
        WHEN q7_promedio = '7.0–7.9' THEN 2
        WHEN q7_promedio = '8.0–8.9' THEN 3
        WHEN q7_promedio = '9.0–10.0' THEN 4
        ELSE NULL
    END AS promedio_nivel

FROM rendimiento_academico;

SELECT
    boleta,
    q7_promedio,
    promedio_nivel
FROM vw_rendimiento_academico_transformado;

SELECT COUNT(*) AS total_registros
FROM vw_rendimiento_academico_transformado;

-- 5ta transformación
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_rendimiento_academico_transformado AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso,

    q7_promedio,
    q8_materias_cursadas,
    q9_materias_reprobadas,
    q10_razon_reprobacion,
    q11_razon_continua_afecta,
    q12_asistencia,
    q13_frecuencia_ausencias,
    q14_razon_ausencia,
    q15_ausencias_afectan,
    q16_recuperar_clases,

    CASE
        WHEN q7_promedio = '6.0–6.9' THEN 1
        WHEN q7_promedio = '7.0–7.9' THEN 2
        WHEN q7_promedio = '8.0–8.9' THEN 3
        WHEN q7_promedio = '9.0–10.0' THEN 4
        ELSE NULL
    END AS promedio_nivel,

    CASE
        WHEN q9_materias_reprobadas = 'Ninguna' THEN 0
        WHEN q9_materias_reprobadas = '1' THEN 1
        WHEN q9_materias_reprobadas = '2' THEN 2
        WHEN q9_materias_reprobadas = '3' THEN 3
        WHEN q9_materias_reprobadas = '4+' THEN 4
        ELSE NULL
    END AS materias_reprobadas_num

FROM rendimiento_academico;

SELECT
    boleta,
    q9_materias_reprobadas,
    materias_reprobadas_num
FROM vw_rendimiento_academico_transformado;

SELECT COUNT(*) AS total_registros
FROM vw_rendimiento_academico_transformado;

-- 6ta transformación
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_rendimiento_academico_transformado AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso,

    q7_promedio,
    q8_materias_cursadas,
    q9_materias_reprobadas,
    q10_razon_reprobacion,
    q11_razon_continua_afecta,
    q12_asistencia,
    q13_frecuencia_ausencias,
    q14_razon_ausencia,
    q15_ausencias_afectan,
    q16_recuperar_clases,

    CASE
        WHEN q7_promedio = '6.0–6.9' THEN 1
        WHEN q7_promedio = '7.0–7.9' THEN 2
        WHEN q7_promedio = '8.0–8.9' THEN 3
        WHEN q7_promedio = '9.0–10.0' THEN 4
        ELSE NULL
    END AS promedio_nivel,

    CASE
        WHEN q9_materias_reprobadas = 'Ninguna' THEN 0
        WHEN q9_materias_reprobadas = '1' THEN 1
        WHEN q9_materias_reprobadas = '2' THEN 2
        WHEN q9_materias_reprobadas = '3' THEN 3
        WHEN q9_materias_reprobadas = '4+' THEN 4
        ELSE NULL
    END AS materias_reprobadas_num,

    CASE
        WHEN q12_asistencia = '90–100%' THEN 4
        WHEN q12_asistencia = '80–89%' THEN 3
        WHEN q12_asistencia = '70–79%' THEN 2
        WHEN q12_asistencia = '60–69%' THEN 1
        WHEN q12_asistencia = '<60%' THEN 0
        ELSE NULL
    END AS asistencia_nivel

FROM rendimiento_academico;

SELECT
    q12_asistencia,
    asistencia_nivel,
    COUNT(*) AS cantidad
FROM vw_rendimiento_academico_transformado
GROUP BY q12_asistencia, asistencia_nivel
ORDER BY asistencia_nivel DESC;



-- 7ma transformación
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_rendimiento_academico_transformado AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso,

    q7_promedio,
    q8_materias_cursadas,
    q9_materias_reprobadas,
    q10_razon_reprobacion,
    q11_razon_continua_afecta,
    q12_asistencia,
    q13_frecuencia_ausencias,
    q14_razon_ausencia,
    q15_ausencias_afectan,
    q16_recuperar_clases,

    CASE
        WHEN q7_promedio = '6.0–6.9' THEN 1
        WHEN q7_promedio = '7.0–7.9' THEN 2
        WHEN q7_promedio = '8.0–8.9' THEN 3
        WHEN q7_promedio = '9.0–10.0' THEN 4
        ELSE NULL
    END AS promedio_nivel,

    CASE
        WHEN q9_materias_reprobadas = 'Ninguna' THEN 0
        WHEN q9_materias_reprobadas = '1' THEN 1
        WHEN q9_materias_reprobadas = '2' THEN 2
        WHEN q9_materias_reprobadas = '3' THEN 3
        WHEN q9_materias_reprobadas = '4+' THEN 4
        ELSE NULL
    END AS materias_reprobadas_num,

    CASE
        WHEN q12_asistencia = '90–100%' THEN 4
        WHEN q12_asistencia = '80–89%' THEN 3
        WHEN q12_asistencia = '70–79%' THEN 2
        WHEN q12_asistencia = '60–69%' THEN 1
        WHEN q12_asistencia = '<60%' THEN 0
        ELSE NULL
    END AS asistencia_nivel,

    CASE
        WHEN q13_frecuencia_ausencias = 'Nunca' THEN 0
        WHEN q13_frecuencia_ausencias = 'Rara vez' THEN 1
        WHEN q13_frecuencia_ausencias = 'Algunas veces' THEN 2
        WHEN q13_frecuencia_ausencias = 'Frecuentemente' THEN 3
        WHEN q13_frecuencia_ausencias = 'Muy frecuentemente' THEN 4
        ELSE NULL
    END AS frecuencia_ausencias_nivel

FROM rendimiento_academico;

SELECT
    q13_frecuencia_ausencias,
    frecuencia_ausencias_nivel,
    COUNT(*) AS cantidad
FROM vw_rendimiento_academico_transformado
GROUP BY q13_frecuencia_ausencias, frecuencia_ausencias_nivel
ORDER BY frecuencia_ausencias_nivel;

-- 8ta transformación
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_rendimiento_academico_transformado AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso,

    q7_promedio,
    q8_materias_cursadas,
    q9_materias_reprobadas,
    q10_razon_reprobacion,
    q11_razon_continua_afecta,
    q12_asistencia,
    q13_frecuencia_ausencias,
    q14_razon_ausencia,
    q15_ausencias_afectan,
    q16_recuperar_clases,

    CASE
        WHEN q7_promedio = '6.0–6.9' THEN 1
        WHEN q7_promedio = '7.0–7.9' THEN 2
        WHEN q7_promedio = '8.0–8.9' THEN 3
        WHEN q7_promedio = '9.0–10.0' THEN 4
        ELSE NULL
    END AS promedio_nivel,

    CASE
        WHEN q9_materias_reprobadas = 'Ninguna' THEN 0
        WHEN q9_materias_reprobadas = '1' THEN 1
        WHEN q9_materias_reprobadas = '2' THEN 2
        WHEN q9_materias_reprobadas = '3' THEN 3
        WHEN q9_materias_reprobadas = '4+' THEN 4
        ELSE NULL
    END AS materias_reprobadas_num,

    CASE
        WHEN q12_asistencia = '90–100%' THEN 4
        WHEN q12_asistencia = '80–89%' THEN 3
        WHEN q12_asistencia = '70–79%' THEN 2
        WHEN q12_asistencia = '60–69%' THEN 1
        WHEN q12_asistencia = '<60%' THEN 0
        ELSE NULL
    END AS asistencia_nivel,

    CASE
        WHEN q13_frecuencia_ausencias = 'Nunca' THEN 0
        WHEN q13_frecuencia_ausencias = 'Rara vez' THEN 1
        WHEN q13_frecuencia_ausencias = 'Algunas veces' THEN 2
        WHEN q13_frecuencia_ausencias = 'Frecuentemente' THEN 3
        WHEN q13_frecuencia_ausencias = 'Muy frecuentemente' THEN 4
        ELSE NULL
    END AS frecuencia_ausencias_nivel,

    CASE
        WHEN q14_razon_ausencia = 'No suelo faltar'
            THEN 'Sin ausencias habituales'

        WHEN q14_razon_ausencia IN (
            'Salud',
            'Situaciones familiares',
            'Cansancio'
        )
            THEN 'Personal'

        WHEN q14_razon_ausencia IN (
            'Transporte/traslado',
            'Trabajo'
        )
            THEN 'Externa'

        WHEN q14_razon_ausencia = 'Horarios'
            THEN 'Académica/organizativa'

        WHEN q14_razon_ausencia = 'Dificultad de la materia'
            THEN 'Académica'

        WHEN q14_razon_ausencia = 'Falta de interés'
            THEN 'Motivacional'

        WHEN q14_razon_ausencia = 'Otra'
            THEN 'Otra'

        ELSE NULL
    END AS razon_ausencia_categoria

FROM rendimiento_academico;

SELECT
    q14_razon_ausencia,
    razon_ausencia_categoria,
    COUNT(*) AS cantidad
FROM vw_rendimiento_academico_transformado
GROUP BY
    q14_razon_ausencia,
    razon_ausencia_categoria
ORDER BY cantidad DESC;

-- 9na transformación
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_rendimiento_academico_transformado AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso,

    q7_promedio,
    q8_materias_cursadas,
    q9_materias_reprobadas,
    q10_razon_reprobacion,
    q11_razon_continua_afecta,
    q12_asistencia,
    q13_frecuencia_ausencias,
    q14_razon_ausencia,
    q15_ausencias_afectan,
    q16_recuperar_clases,

    CASE
        WHEN q7_promedio = '6.0–6.9' THEN 1
        WHEN q7_promedio = '7.0–7.9' THEN 2
        WHEN q7_promedio = '8.0–8.9' THEN 3
        WHEN q7_promedio = '9.0–10.0' THEN 4
        ELSE NULL
    END AS promedio_nivel,

    CASE
        WHEN q9_materias_reprobadas = 'Ninguna' THEN 0
        WHEN q9_materias_reprobadas = '1' THEN 1
        WHEN q9_materias_reprobadas = '2' THEN 2
        WHEN q9_materias_reprobadas = '3' THEN 3
        WHEN q9_materias_reprobadas = '4+' THEN 4
        ELSE NULL
    END AS materias_reprobadas_num,

    CASE
        WHEN q12_asistencia = '90–100%' THEN 4
        WHEN q12_asistencia = '80–89%' THEN 3
        WHEN q12_asistencia = '70–79%' THEN 2
        WHEN q12_asistencia = '60–69%' THEN 1
        WHEN q12_asistencia = '<60%' THEN 0
        ELSE NULL
    END AS asistencia_nivel,

    CASE
        WHEN q13_frecuencia_ausencias = 'Nunca' THEN 0
        WHEN q13_frecuencia_ausencias = 'Rara vez' THEN 1
        WHEN q13_frecuencia_ausencias = 'Algunas veces' THEN 2
        WHEN q13_frecuencia_ausencias = 'Frecuentemente' THEN 3
        WHEN q13_frecuencia_ausencias = 'Muy frecuentemente' THEN 4
        ELSE NULL
    END AS frecuencia_ausencias_nivel,

    CASE
        WHEN q14_razon_ausencia = 'No suelo faltar'
            THEN 'Sin ausencias habituales'
        WHEN q14_razon_ausencia IN (
            'Salud',
            'Situaciones familiares',
            'Cansancio'
        )
            THEN 'Personal'
        WHEN q14_razon_ausencia IN (
            'Transporte/traslado',
            'Trabajo'
        )
            THEN 'Externa'
        WHEN q14_razon_ausencia = 'Horarios'
            THEN 'Académica/organizativa'
        WHEN q14_razon_ausencia = 'Dificultad de la materia'
            THEN 'Académica'
        WHEN q14_razon_ausencia = 'Falta de interés'
            THEN 'Motivacional'
        WHEN q14_razon_ausencia = 'Otra'
            THEN 'Otra'
        ELSE NULL
    END AS razon_ausencia_categoria,

    CASE
        WHEN q15_ausencias_afectan = 'Nada' THEN 0
        WHEN q15_ausencias_afectan = 'Poco' THEN 1
        WHEN q15_ausencias_afectan = 'Bastante' THEN 2
        WHEN q15_ausencias_afectan = 'Mucho' THEN 3
        WHEN q15_ausencias_afectan = 'No estoy seguro/a' THEN NULL
        ELSE NULL
    END AS afectacion_ausencias_nivel

FROM rendimiento_academico;

-- 10ma transformación
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_rendimiento_academico_transformado AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso,

    q7_promedio,
    q8_materias_cursadas,
    q9_materias_reprobadas,
    q10_razon_reprobacion,
    q11_razon_continua_afecta,
    q12_asistencia,
    q13_frecuencia_ausencias,
    q14_razon_ausencia,
    q15_ausencias_afectan,
    q16_recuperar_clases,

    CASE
        WHEN q7_promedio = '6.0–6.9' THEN 1
        WHEN q7_promedio = '7.0–7.9' THEN 2
        WHEN q7_promedio = '8.0–8.9' THEN 3
        WHEN q7_promedio = '9.0–10.0' THEN 4
        ELSE NULL
    END AS promedio_nivel,

    CASE
        WHEN q9_materias_reprobadas = 'Ninguna' THEN 0
        WHEN q9_materias_reprobadas = '1' THEN 1
        WHEN q9_materias_reprobadas = '2' THEN 2
        WHEN q9_materias_reprobadas = '3' THEN 3
        WHEN q9_materias_reprobadas = '4+' THEN 4
        ELSE NULL
    END AS materias_reprobadas_num,

    CASE
        WHEN q12_asistencia = '90–100%' THEN 4
        WHEN q12_asistencia = '80–89%' THEN 3
        WHEN q12_asistencia = '70–79%' THEN 2
        WHEN q12_asistencia = '60–69%' THEN 1
        WHEN q12_asistencia = '<60%' THEN 0
        ELSE NULL
    END AS asistencia_nivel,

    CASE
        WHEN q13_frecuencia_ausencias = 'Nunca' THEN 0
        WHEN q13_frecuencia_ausencias = 'Rara vez' THEN 1
        WHEN q13_frecuencia_ausencias = 'Algunas veces' THEN 2
        WHEN q13_frecuencia_ausencias = 'Frecuentemente' THEN 3
        WHEN q13_frecuencia_ausencias = 'Muy frecuentemente' THEN 4
        ELSE NULL
    END AS frecuencia_ausencias_nivel,

    CASE
        WHEN q14_razon_ausencia = 'No suelo faltar'
            THEN 'Sin ausencias habituales'
        WHEN q14_razon_ausencia IN (
            'Salud',
            'Situaciones familiares',
            'Cansancio'
        )
            THEN 'Personal'
        WHEN q14_razon_ausencia IN (
            'Transporte/traslado',
            'Trabajo'
        )
            THEN 'Externa'
        WHEN q14_razon_ausencia = 'Horarios'
            THEN 'Académica/organizativa'
        WHEN q14_razon_ausencia = 'Dificultad de la materia'
            THEN 'Académica'
        WHEN q14_razon_ausencia = 'Falta de interés'
            THEN 'Motivacional'
        WHEN q14_razon_ausencia = 'Otra'
            THEN 'Otra'
        ELSE NULL
    END AS razon_ausencia_categoria,

    CASE
        WHEN q15_ausencias_afectan = 'Nada' THEN 0
        WHEN q15_ausencias_afectan = 'Poco' THEN 1
        WHEN q15_ausencias_afectan = 'Bastante' THEN 2
        WHEN q15_ausencias_afectan = 'Mucho' THEN 3
        WHEN q15_ausencias_afectan = 'No estoy seguro/a' THEN NULL
        ELSE NULL
    END AS afectacion_ausencias_nivel,

    CASE
        WHEN q16_recuperar_clases = 'Muy difícil' THEN 0
        WHEN q16_recuperar_clases = 'Difícil' THEN 1
        WHEN q16_recuperar_clases = 'Regular' THEN 2
        WHEN q16_recuperar_clases = 'Fácil' THEN 3
        WHEN q16_recuperar_clases = 'Muy fácil' THEN 4
        ELSE NULL
    END AS recuperacion_contenidos_nivel

FROM rendimiento_academico;


-- 11va transformación
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_habitos_tiempo_trabajo_transformados AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso,

    q17_tiempo_estudio,
    q18_frecuencia_estudio,
    q19_dificultad_tiempo_estudio,
    q20_horas_sueno,
    q21_sueno_afecta_rendimiento,
    q22_trabaja_estudia,
    q23_horas_trabajo,
    q24_trabajo_afecta_rendimiento,
    q25_impacto_trabajo,

    CASE
        WHEN q17_tiempo_estudio = 'Menos de 1 hora al día' THEN 1
        WHEN q17_tiempo_estudio = '1–2 horas al día' THEN 2
        WHEN q17_tiempo_estudio = '2–3 horas al día' THEN 3
        WHEN q17_tiempo_estudio = '3–4 horas al día' THEN 4
        WHEN q17_tiempo_estudio = 'Más de 4 horas al día' THEN 5
        ELSE NULL
    END AS tiempo_estudio_nivel

FROM habitos_tiempo_trabajo;


-- 12va transformación
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_habitos_tiempo_trabajo_transformados AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso,

    q17_tiempo_estudio,
    q18_frecuencia_estudio,
    q19_dificultad_tiempo_estudio,
    q20_horas_sueno,
    q21_sueno_afecta_rendimiento,
    q22_trabaja_estudia,
    q23_horas_trabajo,
    q24_trabajo_afecta_rendimiento,
    q25_impacto_trabajo,

    CASE
        WHEN q17_tiempo_estudio = 'Menos de 1 hora al día' THEN 1
        WHEN q17_tiempo_estudio = '1–2 horas al día' THEN 2
        WHEN q17_tiempo_estudio = '2–3 horas al día' THEN 3
        WHEN q17_tiempo_estudio = '3–4 horas al día' THEN 4
        WHEN q17_tiempo_estudio = 'Más de 4 horas al día' THEN 5
        ELSE NULL
    END AS tiempo_estudio_nivel,

    CASE
        WHEN q18_frecuencia_estudio = 'Casi nunca' THEN 1
        WHEN q18_frecuencia_estudio = '1 día por semana' THEN 2
        WHEN q18_frecuencia_estudio = '2–3 días por semana' THEN 3
        WHEN q18_frecuencia_estudio = '4–5 días por semana' THEN 4
        WHEN q18_frecuencia_estudio = 'Todos los días' THEN 5
        ELSE NULL
    END AS frecuencia_estudio_nivel

FROM habitos_tiempo_trabajo;


-- 13va transformación
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_habitos_tiempo_trabajo_transformados AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso,

    q17_tiempo_estudio,
    q18_frecuencia_estudio,
    q19_dificultad_tiempo_estudio,
    q20_horas_sueno,
    q21_sueno_afecta_rendimiento,
    q22_trabaja_estudia,
    q23_horas_trabajo,
    q24_trabajo_afecta_rendimiento,
    q25_impacto_trabajo,

    /* Q17 */
    CASE
        WHEN q17_tiempo_estudio = 'Menos de 1 hora al día' THEN 1
        WHEN q17_tiempo_estudio = '1–2 horas al día' THEN 2
        WHEN q17_tiempo_estudio = '2–3 horas al día' THEN 3
        WHEN q17_tiempo_estudio = '3–4 horas al día' THEN 4
        WHEN q17_tiempo_estudio = 'Más de 4 horas al día' THEN 5
        ELSE NULL
    END AS tiempo_estudio_nivel,

    /* Q18 */
    CASE
        WHEN q18_frecuencia_estudio = 'Casi nunca' THEN 1
        WHEN q18_frecuencia_estudio = '1 día por semana' THEN 2
        WHEN q18_frecuencia_estudio = '2–3 días por semana' THEN 3
        WHEN q18_frecuencia_estudio = '4–5 días por semana' THEN 4
        WHEN q18_frecuencia_estudio = 'Todos los días' THEN 5
        ELSE NULL
    END AS frecuencia_estudio_nivel,

    /* Q19 */
    CASE
        WHEN q19_dificultad_tiempo_estudio IN
            ('Falta de tiempo', 'Organización')
            THEN 'Gestión del tiempo'

        WHEN q19_dificultad_tiempo_estudio IN
            ('Trabajo', 'Transporte')
            THEN 'Responsabilidades externas'

        WHEN q19_dificultad_tiempo_estudio IN
            ('Responsabilidades familiares', 'Cansancio')
            THEN 'Situaciones personales'

        WHEN q19_dificultad_tiempo_estudio IN
            ('Motivación')
            THEN 'Motivacional'

        WHEN q19_dificultad_tiempo_estudio IN
            ('Carga académica')
            THEN 'Académica'

        WHEN q19_dificultad_tiempo_estudio = 'Ninguna'
            THEN 'Sin dificultad'

        WHEN q19_dificultad_tiempo_estudio = 'Otra'
            THEN 'Otra'

        ELSE NULL
    END AS dificultad_tiempo_categoria,

    /* Q20 */
    CASE
        WHEN q20_horas_sueno = 'Menos de 5 horas' THEN 1
        WHEN q20_horas_sueno = '5–6 horas' THEN 2
        WHEN q20_horas_sueno = '6–7 horas' THEN 3
        WHEN q20_horas_sueno = '7–8 horas' THEN 4
        WHEN q20_horas_sueno = 'Más de 8 horas' THEN 5
        ELSE NULL
    END AS sueno_nivel,

    /* Q21 */
    CASE
        WHEN q21_sueno_afecta_rendimiento = 'Nada' THEN 0
        WHEN q21_sueno_afecta_rendimiento = 'Poco' THEN 1
        WHEN q21_sueno_afecta_rendimiento = 'Bastante' THEN 2
        WHEN q21_sueno_afecta_rendimiento = 'Mucho' THEN 3
        WHEN q21_sueno_afecta_rendimiento = 'No estoy seguro/a' THEN NULL
        ELSE NULL
    END AS afectacion_sueno_nivel,

    /* Q22 */
    CASE
        WHEN q22_trabaja_estudia = 'No' THEN 0
        WHEN q22_trabaja_estudia = 'Sí' THEN 1
        ELSE NULL
    END AS trabaja_estudia_ind,

    /* Q23 */
    CASE
        WHEN q23_horas_trabajo = '1–10 horas' THEN 1
        WHEN q23_horas_trabajo = '11–20 horas' THEN 2
        WHEN q23_horas_trabajo = '21–30 horas' THEN 3
        WHEN q23_horas_trabajo = '31–40 horas' THEN 4
        WHEN q23_horas_trabajo = 'Más de 40 horas' THEN 5
        ELSE NULL
    END AS horas_trabajo_nivel,

    /* Q24 */
    CASE
        WHEN q24_trabajo_afecta_rendimiento = 'Nada' THEN 0
        WHEN q24_trabajo_afecta_rendimiento = 'Poco' THEN 1
        WHEN q24_trabajo_afecta_rendimiento = 'Bastante' THEN 2
        WHEN q24_trabajo_afecta_rendimiento = 'Mucho' THEN 3
        ELSE NULL
    END AS afectacion_trabajo_nivel

FROM habitos_tiempo_trabajo;



-- 14

USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_transporte_tecnologia_transformados AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso,

    q26_tiempo_traslado,
    q27_medio_transporte,
    q28_traslado_afecta,
    q29_efecto_transporte,
    q30_computadora_propia,
    q31_dispositivo_principal,
    q32_funcionamiento_equipo,
    q33_dificultades_tecnologicas,
    q34_dificultad_tecnologica,

    /* Q26 */
    CASE
        WHEN q26_tiempo_traslado = 'Menos de 30 minutos' THEN 1
        WHEN q26_tiempo_traslado = '30–60 minutos' THEN 2
        WHEN q26_tiempo_traslado = '1–2 horas' THEN 3
        WHEN q26_tiempo_traslado = 'Más de 2 horas' THEN 4
        ELSE NULL
    END AS tiempo_traslado_nivel,

    /* Q28 */
    CASE
        WHEN q28_traslado_afecta = 'Nada' THEN 0
        WHEN q28_traslado_afecta = 'Poco' THEN 1
        WHEN q28_traslado_afecta = 'Bastante' THEN 2
        WHEN q28_traslado_afecta = 'Mucho' THEN 3
        ELSE NULL
    END AS afectacion_traslado_nivel,

    /* Q30 */
    CASE
        WHEN q30_computadora_propia = 'No' THEN 0
        WHEN q30_computadora_propia = 'Sí' THEN 1
        ELSE NULL
    END AS computadora_propia_ind,

    /* Q32 */
    CASE
        WHEN q32_funcionamiento_equipo = 'Muy malo' THEN 0
        WHEN q32_funcionamiento_equipo = 'Malo' THEN 1
        WHEN q32_funcionamiento_equipo = 'Regular' THEN 2
        WHEN q32_funcionamiento_equipo = 'Bueno' THEN 3
        WHEN q32_funcionamiento_equipo = 'Excelente' THEN 4
        ELSE NULL
    END AS funcionamiento_equipo_nivel,

    /* Q33 */
    CASE
        WHEN q33_dificultades_tecnologicas = 'Nunca' THEN 0
        WHEN q33_dificultades_tecnologicas = 'Rara vez' THEN 1
        WHEN q33_dificultades_tecnologicas = 'Algunas veces' THEN 2
        WHEN q33_dificultades_tecnologicas = 'Frecuentemente' THEN 3
        ELSE NULL
    END AS dificultades_tecnologicas_nivel

FROM transporte_tecnologia;

-- 15
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_carga_academica_apoyo_transformados AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso,

    q35_carga_academica,
    q36_carga_afecta_rendimiento,
    q37_razon_carga,
    q38_materias_dificiles,
    q39_razon_dificultad,
    q40_apoyo_recurre,
    q41_apoyo_suficiente,
    q42_apoyo_util,

    /* Q35 */
    CASE
        WHEN q35_carga_academica = 'Muy ligera' THEN 1
        WHEN q35_carga_academica = 'Ligera' THEN 2
        WHEN q35_carga_academica = 'Adecuada' THEN 3
        WHEN q35_carga_academica = 'Pesada' THEN 4
        WHEN q35_carga_academica = 'Muy pesada' THEN 5
        ELSE NULL
    END AS carga_academica_nivel,

    /* Q36 */
    CASE
        WHEN q36_carga_afecta_rendimiento = 'Nada' THEN 0
        WHEN q36_carga_afecta_rendimiento = 'Poco' THEN 1
        WHEN q36_carga_afecta_rendimiento = 'Bastante' THEN 2
        WHEN q36_carga_afecta_rendimiento = 'Mucho' THEN 3
        ELSE NULL
    END AS afectacion_carga_nivel,

    /* Q41 */
    CASE
        WHEN q41_apoyo_suficiente = 'No' THEN 0
        WHEN q41_apoyo_suficiente = 'Parcialmente' THEN 1
        WHEN q41_apoyo_suficiente = 'Sí' THEN 2
        ELSE NULL
    END AS apoyo_suficiente_nivel

FROM carga_academica_apoyo;




-- 16
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_motivacion_permanencia_transformados AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso,

    q43_satisfaccion_carrera,
    q44_motivacion_continuar,
    q45_considera_dejar,
    q46_razon_dejar,
    q47_probabilidad_continuar,

    /* Q43 */
    CASE
        WHEN q43_satisfaccion_carrera = 'Nada satisfecho/a' THEN 1
        WHEN q43_satisfaccion_carrera = 'Poco satisfecho/a' THEN 2
        WHEN q43_satisfaccion_carrera = 'Neutral' THEN 3
        WHEN q43_satisfaccion_carrera = 'Satisfecho/a' THEN 4
        WHEN q43_satisfaccion_carrera = 'Muy satisfecho/a' THEN 5
        ELSE NULL
    END AS satisfaccion_carrera_nivel,

    /* Q44 */
    CASE
        WHEN q44_motivacion_continuar = 'Nada motivado/a' THEN 1
        WHEN q44_motivacion_continuar = 'Poco motivado/a' THEN 2
        WHEN q44_motivacion_continuar = 'Motivado/a' THEN 3
        WHEN q44_motivacion_continuar = 'Muy motivado/a' THEN 4
        ELSE NULL
    END AS motivacion_continuar_nivel,

    /* Q45 */
    CASE
        WHEN q45_considera_dejar = 'No' THEN 0
        WHEN q45_considera_dejar = 'Sí' THEN 1
        ELSE NULL
    END AS considera_dejar_ind,

    /* Q47 */
    CASE
        WHEN q47_probabilidad_continuar = 'Nada probable' THEN 1
        WHEN q47_probabilidad_continuar = 'Probable' THEN 3
        WHEN q47_probabilidad_continuar = 'Muy probable' THEN 4
        WHEN q47_probabilidad_continuar = 'No estoy seguro/a' THEN NULL
        ELSE NULL
    END AS probabilidad_continuar_nivel

FROM motivacion_permanencia;



-- 17
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_trayectoria_academica_transformados AS
SELECT
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    periodo_ingreso,

    q48_materias_recursadas,
    q49_semestre_corresponde,
    q50_razon_retraso,
    q51_interrumpio_estudios,
    q52_duracion_interrupcion,
    q53_razon_interrupcion,

    /* Q48 */
    CASE
        WHEN q48_materias_recursadas = 'No' THEN 0
        WHEN q48_materias_recursadas = 'Sí' THEN 1
        ELSE NULL
    END AS materias_recursadas_ind,

    /* Q49 */
    CASE
        WHEN q49_semestre_corresponde = 'No' THEN 0
        WHEN q49_semestre_corresponde = 'No estoy seguro/a' THEN 1
        WHEN q49_semestre_corresponde = 'Sí' THEN 2
        ELSE NULL
    END AS trayectoria_corresponde_nivel,

    /* Q51 */
    CASE
        WHEN q51_interrumpio_estudios = 'No' THEN 0
        WHEN q51_interrumpio_estudios = 'Sí' THEN 1
        ELSE NULL
    END AS interrupcion_estudios_ind,

    /* Q52 */
    CASE
        WHEN q52_duracion_interrupcion = 'Un semestre' THEN 1
        WHEN q52_duracion_interrupcion = 'Dos semestres' THEN 2
        WHEN q52_duracion_interrupcion = 'Tres semestres' THEN 3
        WHEN q52_duracion_interrupcion = 'Más de tres semestres' THEN 4
        ELSE NULL
    END AS duracion_interrupcion_nivel

FROM trayectoria_academica;



SELECT 
    COUNT(*) AS total_registros,
    COUNT(DISTINCT boleta) AS boletas_unicas
FROM datos_generales;

SELECT 
    COUNT(*) AS registros_sin_boleta
FROM datos_generales
WHERE boleta IS NULL OR TRIM(boleta) = '';