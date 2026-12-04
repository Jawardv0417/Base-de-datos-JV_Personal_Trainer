USE JV_PersonalTrainer
GO

-- ¿Qué objetivos tiene registrado cada cliente y desde cuándo?

SELECT
    c.nombres AS nombre,
    c.apellidos AS apellido,
    o.nombre AS objetivo,
    co.fecha_inicio
FROM Clientes AS c
INNER JOIN ClienteObjetivo AS co ON co.cliente_id = c.cliente_id
INNER JOIN Objetivos AS o ON o.objetivo_id = co.objetivo_id
ORDER BY c.apellidos, c.nombres, o.nombre;
GO


--¿Qué planes se han asignado a cada cliente y cuáles son sus fechas?
SELECT
    c.nombres AS nombre,
    c.apellidos AS apellido,
    p.nombre AS nombre_plan,
    p.nivel,
    cp.fecha_inicio,
    cp.fecha_fin
FROM Clientes AS c
INNER JOIN ClientePlan AS cp ON cp.cliente_id = c.cliente_id
INNER JOIN PlanesEntrenamiento AS p ON p.plan_id = cp.plan_id
ORDER BY c.apellidos, c.nombres, cp.fecha_inicio DESC;
GO


-- ¿Qué ejercicios componen cada plan y con qué series, repeticiones y descanso?
SELECT
    p.plan_id,
    p.nombre AS nombre_plan,
    e.nombre AS ejercicio,
    e.grupo_muscular,
    pe.series,
    pe.repeticiones,
    pe.descanso_seg
FROM PlanesEntrenamiento AS p
INNER JOIN PlanEjercicio AS pe ON pe.plan_id = p.plan_id
INNER JOIN Ejercicios AS e ON e.ejercicio_id = pe.ejercicio_id
ORDER BY p.nombre, e.nombre;
GO

--¿Cuántos objetivos tiene cada cliente, incluidos los que no tienen ninguno?
SELECT
    c.nombres AS nombre,
    c.apellidos AS apellido,
    COUNT(co.objetivo_id) AS cantidad_objetivos
FROM Clientes AS c
LEFT JOIN ClienteObjetivo AS co ON co.cliente_id = c.cliente_id
GROUP BY c.cliente_id, c.nombres, c.apellidos
ORDER BY cantidad_objetivos DESC
GO


--¿Cuántos ejercicios distintos contiene cada plan, incluidos los planes vacios?
SELECT
    p.nombre AS nombre_plan,
    COUNT(pe.ejercicio_id) AS cantidad_ejercicios
FROM PlanesEntrenamiento AS p
LEFT JOIN PlanEjercicio AS pe ON pe.plan_id = p.plan_id
GROUP BY p.nombre
ORDER BY cantidad_ejercicios DESC
GO


-- ¿Qué clientes tienen más de un plan de entrenamiento?

SELECT
    c.nombres AS nombre,
    c.apellidos AS apellido,
    COUNT(cp.plan_id) AS cantidad_planes
FROM Clientes AS c
INNER JOIN ClientePlan AS cp ON c.cliente_id = cp.cliente_id
GROUP BY c.cliente_id, c.nombres, c.apellidos
HAVING COUNT(cp.plan_id) > 1
ORDER BY cantidad_planes DESC;
GO



SELECT * FROM Objetivos
SELECT * FROM Clientes
SELECT * FROM ClienteObjetivo