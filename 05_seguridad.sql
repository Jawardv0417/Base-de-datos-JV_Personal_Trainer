USE master;
GO

CREATE LOGIN Entrenador_Pablo WITH PASSWORD = 'Entrenador#JV2026', CHECK_POLICY = ON;
CREATE LOGIN Cliente_Pedro WITH PASSWORD = 'Cliente#JV2026', CHECK_POLICY = ON;
GO

USE JV_PersonalTrainer;
GO

CREATE USER Entrenador_Pablo FOR LOGIN Entrenador_Pablo;
CREATE USER Cliente_Pedro FOR LOGIN Cliente_Pedro;
GO

CREATE ROLE entrenadores;
CREATE ROLE clientes;
GO

ALTER ROLE entrenadores ADD MEMBER Entrenador_Pablo;
ALTER ROLE clientes ADD MEMBER Cliente_Pedro;
GO

--PERMISOS DEL ROL ENTRENADORES

GRANT SELECT, INSERT, UPDATE ON Clientes TO entrenadores;
GRANT SELECT, INSERT, UPDATE ON Objetivos TO entrenadores;
GRANT SELECT, INSERT, UPDATE ON PlanesEntrenamiento TO entrenadores;
GRANT SELECT, INSERT, UPDATE ON Ejercicios TO entrenadores;
GRANT SELECT, INSERT, UPDATE ON ClienteObjetivo TO entrenadores;
GRANT SELECT, INSERT, UPDATE ON PlanEjercicio TO entrenadores;
GRANT SELECT, INSERT, UPDATE ON ClientePlan TO entrenadores;
GRANT SELECT ON VW_ClientesPlanes TO entrenadores;
GRANT EXECUTE ON PR_AsignarPlanCliente TO entrenadores;
GO

--PERMISOS DEL ROL CLIENTES

GRANT SELECT ON Objetivos TO clientes;
GRANT SELECT ON PlanesEntrenamiento TO clientes;
GRANT SELECT ON Ejercicios TO clientes;
GRANT SELECT ON PlanEjercicio TO clientes;
GO


--PRUEBA DEL ROL ENTRENADORES

EXECUTE AS USER = 'Entrenador_Pablo';
SELECT TOP (5) cliente_id, nombres, apellidos FROM Clientes;
REVERT;

--PRUEBAS DEL ROL CLIENTES

EXECUTE AS USER = 'cliente_demo';
SELECT TOP (5) ejercicio_id, nombre, grupo_muscular FROM Ejercicios;
SELECT TOP (5) plan_id, nombre, nivel FROM PlanesEntrenamiento;
REVERT;