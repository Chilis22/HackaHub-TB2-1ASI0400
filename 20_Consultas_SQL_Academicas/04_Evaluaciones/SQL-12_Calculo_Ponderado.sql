-- SQL-12 | Cálculo ponderado por evaluación
-- Propósito: Calculamos el puntaje de una evaluación completa de Pulso Hídrico.
-- Parámetro: ID real 1, evaluación finalizada de la fase Prototipo.

DECLARE @IdEvaluacion int = 1;

SELECT dbo.fn_CalcularPuntajeEvaluacion(@IdEvaluacion) AS puntajePonderado;
