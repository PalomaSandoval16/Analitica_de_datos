USE sistema_rendimiento_academico;

CREATE TABLE dm_rendimiento_academico (
    id_registro INT AUTO_INCREMENT PRIMARY KEY,

    -- DATOS GENERALES
    boleta VARCHAR(30) NOT NULL,
    nombre_completo VARCHAR(150),
    carrera VARCHAR(100),
    edad VARCHAR(20),
    semestre VARCHAR(30),
    semestre_num INT,
    periodo_ingreso VARCHAR(20),
    periodo_ingreso_num INT,
    edad_rango_num INT,

    -- RENDIMIENTO ACADÉMICO
    promedio VARCHAR(30),
    promedio_nivel INT,
    materias_cursadas VARCHAR(30),
    materias_reprobadas VARCHAR(30),
    materias_reprobadas_num INT,
    razon_reprobacion VARCHAR(255),
    razon_reprobacion_continua VARCHAR(100),
    asistencia VARCHAR(30),
    asistencia_nivel INT,
    frecuencia_ausencias VARCHAR(50),
    frecuencia_ausencias_nivel INT,
    razon_ausencia VARCHAR(100),
    razon_ausencia_categoria VARCHAR(50),
    afectacion_ausencias VARCHAR(50),
    afectacion_ausencias_nivel INT,
    recuperacion_contenidos VARCHAR(50),
    recuperacion_contenidos_nivel INT,

    -- HÁBITOS, TIEMPO Y TRABAJO
    tiempo_estudio VARCHAR(50),
    tiempo_estudio_nivel INT,
    frecuencia_estudio VARCHAR(50),
    frecuencia_estudio_nivel INT,
    dificultad_tiempo_estudio VARCHAR(100),
    dificultad_tiempo_categoria VARCHAR(50),
    horas_sueno VARCHAR(50),
    sueno_nivel INT,
    sueno_afecta_rendimiento VARCHAR(50),
    afectacion_sueno_nivel INT,
    trabaja_estudia VARCHAR(20),
    trabaja_estudia_ind INT,
    horas_trabajo VARCHAR(50),
    horas_trabajo_nivel INT,
    trabajo_afecta_rendimiento VARCHAR(50),
    afectacion_trabajo_nivel INT,
    impacto_trabajo VARCHAR(255),

    -- TRANSPORTE Y TECNOLOGÍA
    tiempo_traslado VARCHAR(50),
    tiempo_traslado_nivel INT,
    transporte_principal VARCHAR(100),
    transporte_afecta VARCHAR(50),
    afectacion_traslado_nivel INT,
    impacto_transporte VARCHAR(255),
    computadora_propia VARCHAR(20),
    computadora_propia_ind INT,
    dispositivo_principal VARCHAR(100),
    funcionamiento_equipo VARCHAR(50),
    funcionamiento_equipo_nivel INT,
    dificultades_tecnologicas VARCHAR(50),
    dificultades_tecnologicas_nivel INT,
    dificultad_tecnologica_principal VARCHAR(100),

    -- CARGA ACADÉMICA Y APOYO
    carga_academica VARCHAR(50),
    carga_academica_nivel INT,
    carga_afecta_rendimiento VARCHAR(50),
    afectacion_carga_nivel INT,
    razon_afectacion_carga VARCHAR(255),
    tipo_materia_dificil VARCHAR(100),
    razon_dificultad_materia VARCHAR(255),
    apoyo_academico VARCHAR(100),
    apoyo_suficiente VARCHAR(50),
    apoyo_suficiente_nivel INT,
    apoyo_mas_util VARCHAR(100),

    -- MOTIVACIÓN Y PERMANENCIA
    satisfaccion_carrera VARCHAR(50),
    satisfaccion_carrera_nivel INT,
    motivacion_continuar VARCHAR(50),
    motivacion_continuar_nivel INT,
    considera_dejar VARCHAR(20),
    considera_dejar_ind INT,
    razon_dejar VARCHAR(255),
    probabilidad_continuar VARCHAR(50),
    probabilidad_continuar_nivel INT,

    -- TRAYECTORIA ACADÉMICA
    materias_recursadas VARCHAR(20),
    materias_recursadas_ind INT,
    corresponde_semestre VARCHAR(50),
    trayectoria_corresponde_nivel INT,
    razon_retraso VARCHAR(255),
    interrupcion_estudios VARCHAR(20),
    interrupcion_estudios_ind INT,
    duracion_interrupcion VARCHAR(50),
    duracion_interrupcion_nivel INT,
    razon_interrupcion VARCHAR(255),

    -- FECHA DE CARGA
    fecha_carga DATETIME DEFAULT CURRENT_TIMESTAMP,

    -- IDENTIFICADOR ÚNICO DEL ESTUDIANTE
    UNIQUE (boleta)
);


-- INTERGACIÓN
USE sistema_rendimiento_academico;

SELECT
    COUNT(*) AS registros_integrados,
    COUNT(DISTINCT dg.boleta) AS estudiantes_unicos
FROM vw_datos_generales_transformados dg
INNER JOIN vw_rendimiento_academico_transformado ra
    ON dg.boleta = ra.boleta
INNER JOIN vw_habitos_tiempo_trabajo_transformados ht
    ON dg.boleta = ht.boleta
INNER JOIN vw_transporte_tecnologia_transformados tt
    ON dg.boleta = tt.boleta
INNER JOIN vw_carga_academica_apoyo_transformados ca
    ON dg.boleta = ca.boleta
INNER JOIN vw_motivacion_permanencia_transformados mp
    ON dg.boleta = mp.boleta
INNER JOIN vw_trayectoria_academica_transformados ta
    ON dg.boleta = ta.boleta;
    
    
    -- INTEGRACION 2
    USE sistema_rendimiento_academico;

INSERT INTO dm_rendimiento_academico (

    -- DATOS GENERALES
    boleta,
    nombre_completo,
    carrera,
    edad,
    semestre,
    semestre_num,
    periodo_ingreso,
    periodo_ingreso_num,
    edad_rango_num,

    -- RENDIMIENTO ACADÉMICO
    promedio,
    promedio_nivel,
    materias_cursadas,
    materias_reprobadas,
    materias_reprobadas_num,
    razon_reprobacion,
    razon_reprobacion_continua,
    asistencia,
    asistencia_nivel,
    frecuencia_ausencias,
    frecuencia_ausencias_nivel,
    razon_ausencia,
    razon_ausencia_categoria,
    afectacion_ausencias,
    afectacion_ausencias_nivel,
    recuperacion_contenidos,
    recuperacion_contenidos_nivel,

    -- HÁBITOS, TIEMPO Y TRABAJO
    tiempo_estudio,
    tiempo_estudio_nivel,
    frecuencia_estudio,
    frecuencia_estudio_nivel,
    dificultad_tiempo_estudio,
    dificultad_tiempo_categoria,
    horas_sueno,
    sueno_nivel,
    sueno_afecta_rendimiento,
    afectacion_sueno_nivel,
    trabaja_estudia,
    trabaja_estudia_ind,
    horas_trabajo,
    horas_trabajo_nivel,
    trabajo_afecta_rendimiento,
    afectacion_trabajo_nivel,
    impacto_trabajo,

    -- TRANSPORTE Y TECNOLOGÍA
    tiempo_traslado,
    tiempo_traslado_nivel,
    transporte_principal,
    transporte_afecta,
    afectacion_traslado_nivel,
    impacto_transporte,
    computadora_propia,
    computadora_propia_ind,
    dispositivo_principal,
    funcionamiento_equipo,
    funcionamiento_equipo_nivel,
    dificultades_tecnologicas,
    dificultades_tecnologicas_nivel,
    dificultad_tecnologica_principal,

    -- CARGA ACADÉMICA Y APOYO
    carga_academica,
    carga_academica_nivel,
    carga_afecta_rendimiento,
    afectacion_carga_nivel,
    razon_afectacion_carga,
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

    -- TRAYECTORIA ACADÉMICA
    materias_recursadas,
    materias_recursadas_ind,
    corresponde_semestre,
    trayectoria_corresponde_nivel,
    razon_retraso,
    interrupcion_estudios,
    interrupcion_estudios_ind,
    duracion_interrupcion,
    duracion_interrupcion_nivel,
    razon_interrupcion

)

SELECT

    -- DATOS GENERALES
    dg.boleta,
    dg.nombre_completo,
    dg.carrera,
    dg.edad,
    dg.semestre,
    dg.semestre_num,
    dg.periodo_ingreso,
    dg.periodo_ingreso_num,
    dg.edad_rango_num,

    -- RENDIMIENTO ACADÉMICO
    ra.q7_promedio,
    ra.promedio_nivel,
    ra.q8_materias_cursadas,
    ra.q9_materias_reprobadas,
    ra.materias_reprobadas_num,
    ra.q10_razon_reprobacion,
    ra.q11_razon_continua_afecta,
    ra.q12_asistencia,
    ra.asistencia_nivel,
    ra.q13_frecuencia_ausencias,
    ra.frecuencia_ausencias_nivel,
    ra.q14_razon_ausencia,
    ra.razon_ausencia_categoria,
    ra.q15_ausencias_afectan,
    ra.afectacion_ausencias_nivel,
    ra.q16_recuperar_clases,
    ra.recuperacion_contenidos_nivel,

    -- HÁBITOS, TIEMPO Y TRABAJO
    ht.q17_tiempo_estudio,
    ht.tiempo_estudio_nivel,
    ht.q18_frecuencia_estudio,
    ht.frecuencia_estudio_nivel,
    ht.q19_dificultad_tiempo_estudio,
    ht.dificultad_tiempo_categoria,
    ht.q20_horas_sueno,
    ht.sueno_nivel,
    ht.q21_sueno_afecta_rendimiento,
    ht.afectacion_sueno_nivel,
    ht.q22_trabaja_estudia,
    ht.trabaja_estudia_ind,
    ht.q23_horas_trabajo,
    ht.horas_trabajo_nivel,
    ht.q24_trabajo_afecta_rendimiento,
    ht.afectacion_trabajo_nivel,
    ht.q25_impacto_trabajo,

    -- TRANSPORTE Y TECNOLOGÍA
    tt.q26_tiempo_traslado,
    tt.tiempo_traslado_nivel,
    tt.q27_medio_transporte,
    tt.q28_traslado_afecta,
    tt.afectacion_traslado_nivel,
    tt.q29_efecto_transporte,
    tt.q30_computadora_propia,
    tt.computadora_propia_ind,
    tt.q31_dispositivo_principal,
    tt.q32_funcionamiento_equipo,
    tt.funcionamiento_equipo_nivel,
    tt.q33_dificultades_tecnologicas,
    tt.dificultades_tecnologicas_nivel,
    tt.q34_dificultad_tecnologica,

    -- CARGA ACADÉMICA Y APOYO
    ca.q35_carga_academica,
    ca.carga_academica_nivel,
    ca.q36_carga_afecta_rendimiento,
    ca.afectacion_carga_nivel,
    ca.q37_razon_carga,
    ca.q38_materias_dificiles,
    ca.q39_razon_dificultad,
    ca.q40_apoyo_recurre,
    ca.q41_apoyo_suficiente,
    ca.apoyo_suficiente_nivel,
    ca.q42_apoyo_util,

    -- MOTIVACIÓN Y PERMANENCIA
    mp.q43_satisfaccion_carrera,
    mp.satisfaccion_carrera_nivel,
    mp.q44_motivacion_continuar,
    mp.motivacion_continuar_nivel,
    mp.q45_considera_dejar,
    mp.considera_dejar_ind,
    mp.q46_razon_dejar,
    mp.q47_probabilidad_continuar,
    mp.probabilidad_continuar_nivel,

    -- TRAYECTORIA ACADÉMICA
    ta.q48_materias_recursadas,
    ta.materias_recursadas_ind,
    ta.q49_semestre_corresponde,
    ta.trayectoria_corresponde_nivel,
    ta.q50_razon_retraso,
    ta.q51_interrumpio_estudios,
    ta.interrupcion_estudios_ind,
    ta.q52_duracion_interrupcion,
    ta.duracion_interrupcion_nivel,
    ta.q53_razon_interrupcion

FROM vw_datos_generales_transformados dg

INNER JOIN vw_rendimiento_academico_transformado ra
    ON dg.boleta = ra.boleta

INNER JOIN vw_habitos_tiempo_trabajo_transformados ht
    ON dg.boleta = ht.boleta

INNER JOIN vw_transporte_tecnologia_transformados tt
    ON dg.boleta = tt.boleta

INNER JOIN vw_carga_academica_apoyo_transformados ca
    ON dg.boleta = ca.boleta

INNER JOIN vw_motivacion_permanencia_transformados mp
    ON dg.boleta = mp.boleta

INNER JOIN vw_trayectoria_academica_transformados ta
    ON dg.boleta = ta.boleta;