USE JV_PersonalTrainer;
GO

--VIEW
--¿Cuáles son los clientes y qué planes tienen asignados?

CREATE OR ALTER VIEW VW_ClientesPlanes
AS
SELECT
    c.cliente_id,
    c.nombres,
    c.apellidos,
    c.correo,
    c.estado AS estado_cliente,
    p.plan_id,
    p.nombre AS nombre_plan,
    p.nivel,
    p.dias_por_semana,
    cp.fecha_inicio,
    cp.fecha_fin
FROM dbo.Clientes AS c
LEFT JOIN dbo.ClientePlan AS cp ON cp.cliente_id = c.cliente_id
LEFT JOIN dbo.PlanesEntrenamiento AS p ON p.plan_id = cp.plan_id;
GO



-- PROCEDIMIENTO 
-- Propósito: asignar un plan a un cliente, verificando que:
-- El cliente exista y este ACTIVO.
-- El plan exista y este ACTIVO.
-- La fecha de inicio sea obligatoria.
-- La fecha de fin no sea anterior a la de inicio.
-- El cliente no tenga otro plan con la misma fecha de inicio.

CREATE OR ALTER PROCEDURE PR_AsignarPlanCliente
    @cliente_id INT,
    @plan_id INT,
    @fecha_inicio DATE,
    @fecha_fin DATE = NULL
AS
BEGIN
    SET NOCOUNT ON;    

    IF @cliente_id IS NULL OR NOT EXISTS (
        SELECT * FROM Clientes
        WHERE cliente_id = @cliente_id AND estado = 'ACTIVO'
    )
        THROW 50001, 'El cliente no existe o no esta ACTIVO.', 1;

    IF @plan_id IS NULL OR NOT EXISTS (
        SELECT * FROM PlanesEntrenamiento
        WHERE plan_id = @plan_id AND estado = 'ACTIVO'
    )
        THROW 50002, 'El plan no existe o no esta ACTIVO.', 2;

    IF @fecha_inicio IS NULL
        THROW 50003, 'La fecha de inicio es obligatoria.', 3;

    IF @fecha_fin IS NOT NULL AND @fecha_fin < @fecha_inicio
        THROW 50004, 'La fecha de fin no puede ser anterior a la de inicio.', 4;

    IF EXISTS (
        SELECT * FROM ClientePlan
        WHERE cliente_id = @cliente_id AND fecha_inicio = @fecha_inicio
    )
        THROW 50005, 'El cliente ya tiene un plan asignado en esa fecha de inicio.', 5;

    INSERT INTO ClientePlan (cliente_id, plan_id, fecha_inicio, fecha_fin)
    VALUES (@cliente_id, @plan_id, @fecha_inicio, @fecha_fin);
END;
GO


-- TRIGGER 
-- Propósito: impedir asignaciones de planes a clientes inactivos
-- o de planes inactivos, incluso si se insertan o actualizan
-- VARIAS filas en una misma instruccion SQL.
-- 'inserted' es una tabla virtual, no una sola fila.
CREATE OR ALTER TRIGGER TR_ClientePlan_ValidarActivos
ON ClientePlan
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT * FROM inserted AS i
        INNER JOIN Clientes AS c ON c.cliente_id = i.cliente_id
        WHERE c.estado <> 'ACTIVO'
    )
        THROW 50006, 'No se pueden asignar planes a clientes INACTIVOS.', 1;

    IF EXISTS (
        SELECT * FROM inserted AS i
        INNER JOIN PlanesEntrenamiento AS p ON p.plan_id = i.plan_id
        WHERE p.estado <> 'ACTIVO'
    )
        THROW 50007, 'No se pueden asignar planes INACTIVOS.', 1;
END;
GO