CREATE DATABASE JV_PersonalTrainer
GO

USE JV_PersonalTrainer
GO

CREATE TABLE Clientes (
    cliente_id INT IDENTITY(1,1) NOT NULL,
    nombres NVARCHAR(60) NOT NULL,
    apellidos NVARCHAR(60) NOT NULL,
    correo NVARCHAR(120) NOT NULL,
    telefono VARCHAR(20) NULL,
    fecha_registro DATE NOT NULL CONSTRAINT DF_Clientes_FechaRegistro DEFAULT GETDATE(),
    estado VARCHAR(10) NOT NULL CONSTRAINT DF_Clientes_Estado DEFAULT ('ACTIVO'),
    CONSTRAINT PK_Clientes PRIMARY KEY (cliente_id),
    CONSTRAINT UQ_Clientes_Correo UNIQUE (correo),
    CONSTRAINT CK_Clientes_Estado CHECK (estado IN ('ACTIVO','INACTIVO'))    
);
GO

CREATE TABLE Objetivos (
    objetivo_id INT IDENTITY(1,1) NOT NULL,
    nombre NVARCHAR(80) NOT NULL,
    descripcion NVARCHAR(250) NULL,
    CONSTRAINT PK_Objetivos PRIMARY KEY (objetivo_id),
    CONSTRAINT UQ_Objetivos_Nombre UNIQUE (nombre)
);
GO

CREATE TABLE PlanesEntrenamiento (
    plan_id INT IDENTITY(1,1) NOT NULL,    
    nombre NVARCHAR(100) NOT NULL,
    nivel NVARCHAR(15) NOT NULL,
    dias_por_semana INT NOT NULL,
    estado VARCHAR(10) NOT NULL CONSTRAINT DF_Planes_Estado DEFAULT ('ACTIVO'),
    CONSTRAINT PK_PlanesEntrenamiento PRIMARY KEY (plan_id),    
    CONSTRAINT CK_Planes_Nivel CHECK (nivel IN ('PRINCIPIANTE','INTERMEDIO','AVANZADO')),
    CONSTRAINT CK_Planes_Dias CHECK (dias_por_semana BETWEEN 1 AND 7),
    CONSTRAINT CK_Planes_Estado CHECK (estado IN ('ACTIVO','INACTIVO'))
);
GO

CREATE TABLE Ejercicios (
    ejercicio_id INT IDENTITY(1,1) NOT NULL,
    nombre NVARCHAR(90) NOT NULL,
    grupo_muscular VARCHAR(25) NOT NULL,
    peso NVARCHAR(50) NOT NULL CONSTRAINT DF_Ejercicios_Peso DEFAULT (N'Peso corporal'),
    CONSTRAINT PK_Ejercicios PRIMARY KEY (ejercicio_id),
    CONSTRAINT UQ_Ejercicios_Nombre UNIQUE (nombre),
    CONSTRAINT CK_Ejercicios_Grupo CHECK (grupo_muscular IN
        ('PIERNAS','PECHO','ESPALDA','HOMBROS','BRAZOS','CORE','CARDIO','CUERPO COMPLETO'))
);
GO

CREATE TABLE ClienteObjetivo (
    cliente_objetivo_id INT IDENTITY(1,1) NOT NULL,
    cliente_id INT NOT NULL,
    objetivo_id INT NOT NULL,
    fecha_inicio DATE NOT NULL CONSTRAINT DF_ClienteObjetivo_Fecha DEFAULT GETDATE(),    
    CONSTRAINT PK_ClienteObjetivo PRIMARY KEY (cliente_objetivo_id),
    CONSTRAINT UQ_ClienteObjetivo_Par UNIQUE (cliente_id, objetivo_id),
    CONSTRAINT FK_ClienteObjetivo_Cliente FOREIGN KEY (cliente_id) REFERENCES Clientes(cliente_id),
    CONSTRAINT FK_ClienteObjetivo_Objetivo FOREIGN KEY (objetivo_id) REFERENCES Objetivos(objetivo_id)   
);
GO

CREATE TABLE PlanEjercicio (
    plan_ejercicio_id INT IDENTITY(1,1) NOT NULL,
    plan_id INT NOT NULL,
    ejercicio_id INT NOT NULL,    
    series INT NOT NULL,
    repeticiones INT NOT NULL,
    descanso_seg INT NOT NULL CONSTRAINT DF_PlanEjercicio_Descanso DEFAULT (60),
    CONSTRAINT PK_PlanEjercicio PRIMARY KEY (plan_ejercicio_id),
    CONSTRAINT UQ_PlanEjercicio_Par UNIQUE (plan_id, ejercicio_id),    
    CONSTRAINT FK_PlanEjercicio_Plan FOREIGN KEY (plan_id) REFERENCES PlanesEntrenamiento(plan_id),
    CONSTRAINT FK_PlanEjercicio_Ejercicio FOREIGN KEY (ejercicio_id) REFERENCES Ejercicios(ejercicio_id),    
    CONSTRAINT CK_PlanEjercicio_Series CHECK (series BETWEEN 1 AND 6),
    CONSTRAINT CK_PlanEjercicio_Repeticiones CHECK (repeticiones BETWEEN 1 AND 20),
    CONSTRAINT CK_PlanEjercicio_Descanso CHECK (descanso_seg BETWEEN 0 AND 200)
);
GO

CREATE TABLE ClientePlan (
    cliente_plan_id INT IDENTITY(1,1) NOT NULL,
    cliente_id INT NOT NULL,
    plan_id INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NULL,
    CONSTRAINT PK_ClientePlan PRIMARY KEY (cliente_plan_id),
    CONSTRAINT UQ_ClientePlan_ClienteInicio UNIQUE (cliente_id, fecha_inicio),
    CONSTRAINT FK_ClientePlan_Cliente FOREIGN KEY (cliente_id) REFERENCES Clientes(cliente_id),
    CONSTRAINT FK_ClientePlan_Plan FOREIGN KEY (plan_id) REFERENCES PlanesEntrenamiento(plan_id),
    CONSTRAINT CK_ClientePlan_Fechas CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_inicio)
);
GO