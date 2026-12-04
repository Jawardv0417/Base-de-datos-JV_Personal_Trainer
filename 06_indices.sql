USE JV_PersonalTrainer;
GO

CREATE NONCLUSTERED INDEX IX_Clientes_NombresApellidos ON Clientes (nombres, apellidos);
GO

CREATE NONCLUSTERED INDEX IX_Planes_Nombre ON PlanesEntrenamiento (nombre);
GO