-- SQL-12 | Cálculo ponderado por evaluación
-- Propósito: Sumar los puntajes ponderados de una evaluación completa.
-- Parámetros: @IdEvaluacion.
-- Definición única. Instalar mediante Instalar_Objetos.sql en modo sqlcmd.

CREATE FUNCTION dbo.fn_CalcularPuntajeEvaluacion(@IdEvaluacion int)
RETURNS decimal(19, 6)
AS
BEGIN
    DECLARE @IdRubrica int, @Esperados int, @Calificados int, @Validos int;
    DECLARE @Peso decimal(19, 2), @Puntaje decimal(19, 6);

    SELECT @IdRubrica = a.idRubrica
    FROM dbo.EVALUACION AS ev
    JOIN dbo.ASIGNACION_JURADO AS a ON a.idAsignacionJurado = ev.idAsignacionJurado
    WHERE ev.idEvaluacion = @IdEvaluacion;
    IF @IdRubrica IS NULL RETURN NULL;

    -- Contar todos los criterios y solo las calificaciones en su rango.
    SELECT @Esperados = COUNT(*), @Peso = SUM(c.ponderacion),
           @Validos = COUNT(CASE WHEN cal.puntaje BETWEEN c.puntajeMinimo AND c.puntajeMaximo THEN 1 END),
           @Puntaje = SUM(CONVERT(decimal(19, 6), cal.puntaje * c.ponderacion / CONVERT(decimal(5, 2), 100)))
    FROM dbo.CRITERIO AS c
    LEFT JOIN dbo.CALIFICACION_CRITERIO AS cal
      ON cal.idCriterio = c.idCriterio AND cal.idEvaluacion = @IdEvaluacion
    WHERE c.idRubrica = @IdRubrica;

    SELECT @Calificados = COUNT(*) FROM dbo.CALIFICACION_CRITERIO WHERE idEvaluacion = @IdEvaluacion;
    IF @Esperados = 0 OR @Peso <> 100 OR @Validos <> @Esperados OR @Calificados <> @Esperados
        RETURN NULL;
    RETURN @Puntaje;
END;
