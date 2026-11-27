USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_indicadores_generales AS
SELECT
    COUNT(*) AS total_estudiantes,

    ROUND(AVG(promedio_nivel), 2) AS promedio_nivel_general,

    ROUND(AVG(asistencia_nivel), 2) AS asistencia_nivel_general,

    ROUND(AVG(frecuencia_ausencias_nivel), 2) AS frecuencia_ausencias_general,

    ROUND(AVG(materias_reprobadas_num), 2) AS promedio_materias_reprobadas,

    ROUND(AVG(tiempo_estudio_nivel), 2) AS tiempo_estudio_general,

    ROUND(AVG(sueno_nivel), 2) AS sueno_general,

    ROUND(AVG(carga_academica_nivel), 2) AS carga_academica_general,

    ROUND(AVG(satisfaccion_carrera_nivel), 2) AS satisfaccion_carrera_general,

    ROUND(AVG(motivacion_continuar_nivel), 2) AS motivacion_continuar_general

FROM dm_rendimiento_academico;



SELECT *
FROM vw_indicadores_generales;



-- CARRERA
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_indicadores_por_carrera AS
SELECT
    carrera,

    COUNT(*) AS total_estudiantes,

    ROUND(AVG(promedio_nivel), 2) AS promedio_nivel,

    ROUND(AVG(asistencia_nivel), 2) AS asistencia_nivel,

    ROUND(AVG(materias_reprobadas_num), 2) AS materias_reprobadas_promedio,

    ROUND(AVG(tiempo_estudio_nivel), 2) AS tiempo_estudio_nivel,

    ROUND(AVG(carga_academica_nivel), 2) AS carga_academica_nivel,

    ROUND(AVG(satisfaccion_carrera_nivel), 2) AS satisfaccion_carrera_nivel,

    ROUND(AVG(motivacion_continuar_nivel), 2) AS motivacion_continuar_nivel,

    SUM(
        CASE
            WHEN considera_dejar_ind = 1 THEN 1
            ELSE 0
        END
    ) AS estudiantes_consideran_dejar

FROM dm_rendimiento_academico

GROUP BY carrera;


-- SEMESTRE
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_indicadores_por_semestre AS
SELECT
    semestre_num,
    semestre,

    COUNT(*) AS total_estudiantes,

    ROUND(AVG(promedio_nivel), 2) AS promedio_nivel,

    ROUND(AVG(asistencia_nivel), 2) AS asistencia_nivel,

    ROUND(AVG(materias_reprobadas_num), 2) AS materias_reprobadas_promedio,

    ROUND(AVG(carga_academica_nivel), 2) AS carga_academica_nivel,

    ROUND(AVG(motivacion_continuar_nivel), 2) AS motivacion_continuar_nivel,

    SUM(
        CASE
            WHEN considera_dejar_ind = 1 THEN 1
            ELSE 0
        END
    ) AS estudiantes_consideran_dejar,

    SUM(
        CASE
            WHEN interrupcion_estudios_ind = 1 THEN 1
            ELSE 0
        END
    ) AS estudiantes_con_interrupcion

FROM dm_rendimiento_academico

GROUP BY semestre_num, semestre
ORDER BY semestre_num;



-- RENDIMIENTO ACADEMICO
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_asistencia_vs_rendimiento AS
SELECT
    asistencia,
    asistencia_nivel,
    promedio,
    promedio_nivel,
    COUNT(*) AS cantidad_estudiantes
FROM dm_rendimiento_academico
GROUP BY
    asistencia,
    asistencia_nivel,
    promedio,
    promedio_nivel
ORDER BY
    asistencia_nivel DESC,
    promedio_nivel DESC;
    
    
-- TRABAJO
CREATE OR REPLACE VIEW vw_trabajo_vs_rendimiento AS
SELECT
    trabaja_estudia,
    trabaja_estudia_ind,
    promedio,
    promedio_nivel,
    COUNT(*) AS cantidad_estudiantes
FROM dm_rendimiento_academico
GROUP BY
    trabaja_estudia,
    trabaja_estudia_ind,
    promedio,
    promedio_nivel
ORDER BY
    trabaja_estudia_ind,
    promedio_nivel;
    
    
-- CARGA ACADEMICA
CREATE OR REPLACE VIEW vw_carga_vs_reprobacion AS
SELECT
    carga_academica,
    carga_academica_nivel,
    materias_reprobadas,
    materias_reprobadas_num,
    COUNT(*) AS cantidad_estudiantes
FROM dm_rendimiento_academico
GROUP BY
    carga_academica,
    carga_academica_nivel,
    materias_reprobadas,
    materias_reprobadas_num
ORDER BY
    carga_academica_nivel,
    materias_reprobadas_num;
    
    
-- MOTIVACIÓN
CREATE OR REPLACE VIEW vw_motivacion_vs_permanencia AS
SELECT
    motivacion_continuar,
    motivacion_continuar_nivel,
    considera_dejar,
    considera_dejar_ind,
    probabilidad_continuar,
    probabilidad_continuar_nivel,
    COUNT(*) AS cantidad_estudiantes
FROM dm_rendimiento_academico
GROUP BY
    motivacion_continuar,
    motivacion_continuar_nivel,
    considera_dejar,
    considera_dejar_ind,
    probabilidad_continuar,
    probabilidad_continuar_nivel
ORDER BY
    motivacion_continuar_nivel,
    probabilidad_continuar_nivel;
    
    
-- TRANSPORTE
USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_transporte_vs_rendimiento AS
SELECT
    tiempo_traslado,
    tiempo_traslado_nivel,
    promedio,
    promedio_nivel,
    COUNT(*) AS cantidad_estudiantes
FROM dm_rendimiento_academico
GROUP BY
    tiempo_traslado,
    tiempo_traslado_nivel,
    promedio,
    promedio_nivel
ORDER BY
    tiempo_traslado_nivel,
    promedio_nivel;
    
    
    
    
-- Tiempor de estudio
CREATE OR REPLACE VIEW vw_estudio_vs_rendimiento AS
SELECT
    tiempo_estudio,
    tiempo_estudio_nivel,
    promedio,
    promedio_nivel,
    COUNT(*) AS cantidad_estudiantes
FROM dm_rendimiento_academico
GROUP BY
    tiempo_estudio,
    tiempo_estudio_nivel,
    promedio,
    promedio_nivel
ORDER BY
    tiempo_estudio_nivel,
    promedio_nivel;
    
    
-- Tecnologia
CREATE OR REPLACE VIEW vw_tecnologia_vs_rendimiento AS
SELECT
    computadora_propia,
    computadora_propia_ind,
    funcionamiento_equipo,
    funcionamiento_equipo_nivel,
    dificultades_tecnologicas,
    dificultades_tecnologicas_nivel,
    promedio,
    promedio_nivel,
    COUNT(*) AS cantidad_estudiantes
FROM dm_rendimiento_academico
GROUP BY
    computadora_propia,
    computadora_propia_ind,
    funcionamiento_equipo,
    funcionamiento_equipo_nivel,
    dificultades_tecnologicas,
    dificultades_tecnologicas_nivel,
    promedio,
    promedio_nivel
ORDER BY
    computadora_propia_ind,
    promedio_nivel;
    
    
-- TRAYECTORIA
CREATE OR REPLACE VIEW vw_trayectoria_interrupcion AS
SELECT
    materias_recursadas,
    materias_recursadas_ind,
    corresponde_semestre,
    trayectoria_corresponde_nivel,
    interrupcion_estudios,
    interrupcion_estudios_ind,
    duracion_interrupcion,
    duracion_interrupcion_nivel,
    COUNT(*) AS cantidad_estudiantes
FROM dm_rendimiento_academico
GROUP BY
    materias_recursadas,
    materias_recursadas_ind,
    corresponde_semestre,
    trayectoria_corresponde_nivel,
    interrupcion_estudios,
    interrupcion_estudios_ind,
    duracion_interrupcion,
    duracion_interrupcion_nivel
ORDER BY
    interrupcion_estudios_ind,
    duracion_interrupcion_nivel;
    
    
-- INTERRUPCIÓN
CREATE OR REPLACE VIEW vw_razones_interrupcion AS
SELECT
    razon_interrupcion,
    COUNT(*) AS cantidad_estudiantes
FROM dm_rendimiento_academico
WHERE interrupcion_estudios_ind = 1
GROUP BY razon_interrupcion
ORDER BY cantidad_estudiantes DESC;







USE sistema_rendimiento_academico;

CREATE OR REPLACE VIEW vw_dashboard_academico AS
SELECT
    -- IDENTIFICACIÓN Y DATOS GENERALES
    boleta,
    nombre_completo,
    carrera,
    edad,
    edad_rango_num,
    semestre,
    semestre_num,
    periodo_ingreso,
    periodo_ingreso_num,

    -- RENDIMIENTO ACADÉMICO
    promedio,
    promedio_nivel,
    materias_cursadas,
    materias_reprobadas,
    materias_reprobadas_num,

    -- ASISTENCIA
    asistencia,
    asistencia_nivel,
    frecuencia_ausencias,
    frecuencia_ausencias_nivel,
    razon_ausencia,
    razon_ausencia_categoria,
    afectacion_ausencias,
    afectacion_ausencias_nivel,
    recuperacion_contenidos_nivel,

    -- HÁBITOS DE ESTUDIO
    tiempo_estudio,
    tiempo_estudio_nivel,
    frecuencia_estudio,
    frecuencia_estudio_nivel,
    dificultad_tiempo_estudio,
    dificultad_tiempo_categoria,

    -- SUEÑO
    horas_sueno,
    sueno_nivel,
    sueno_afecta_rendimiento,
    afectacion_sueno_nivel,

    -- TRABAJO
    trabaja_estudia,
    trabaja_estudia_ind,
    horas_trabajo,
    horas_trabajo_nivel,
    trabajo_afecta_rendimiento,
    afectacion_trabajo_nivel,
    impacto_trabajo,

    -- TRANSPORTE
    tiempo_traslado,
    tiempo_traslado_nivel,
    transporte_principal,
    transporte_afecta,
    afectacion_traslado_nivel,
    impacto_transporte,

    -- TECNOLOGÍA
    computadora_propia,
    computadora_propia_ind,
    dispositivo_principal,
    funcionamiento_equipo,
    funcionamiento_equipo_nivel,
    dificultades_tecnologicas,
    dificultades_tecnologicas_nivel,
    dificultad_tecnologica_principal,

    -- CARGA ACADÉMICA
    carga_academica,
    carga_academica_nivel,
    carga_afecta_rendimiento,
    afectacion_carga_nivel,
    razon_afectacion_carga,

    -- DIFICULTADES Y APOYO
    tipo_materia_dificil,
    razon_dificultad_materia,
    apoyo_academico,
    apoyo_suficiente,
    apoyo_suficiente_nivel,
    apoyo_mas_util,

    -- MOTIVACIÓN Y PERMANENCIA
    satisfaccion_carrera,
    satisfaccion_carrera_nivel,
    motivacion_continuar,
    motivacion_continuar_nivel,
    considera_dejar,
    considera_dejar_ind,
    razon_dejar,
    probabilidad_continuar,
    probabilidad_continuar_nivel,

    -- TRAYECTORIA
    materias_recursadas,
    materias_recursadas_ind,
    corresponde_semestre,
    trayectoria_corresponde_nivel,
    razon_retraso,

    -- INTERRUPCIÓN
    interrupcion_estudios,
    interrupcion_estudios_ind,
    duracion_interrupcion,
    duracion_interrupcion_nivel,
    razon_interrupcion

FROM dm_rendimiento_academico;

SELECT
    boleta,
    carrera,
    semestre_num,
    promedio_nivel,
    asistencia_nivel,
    materias_reprobadas_num,
    tiempo_estudio_nivel,
    trabaja_estudia_ind,
    tiempo_traslado_nivel,
    carga_academica_nivel,
    motivacion_continuar_nivel,
    considera_dejar_ind,
    materias_recursadas_ind,
    interrupcion_estudios_ind
FROM vw_dashboard_academico
LIMIT 10;