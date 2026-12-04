USE JV_PersonalTrainer
GO


INSERT INTO Clientes (nombres, apellidos, correo, telefono, fecha_registro, estado) VALUES
    (N'Ana', N'Pérez', N'ana.perez@example.com', '8095550101', '2026-01-10', 'ACTIVO'),
    (N'Luis', N'Gómez', N'luis.gomez@example.com', '8095550102', '2026-01-10', 'ACTIVO'),
    (N'Carla', N'Rodríguez', N'carla.rodriguez@example.com', '8095550103', '2026-01-10', 'ACTIVO'),
    (N'José', N'Martínez', N'jose.martinez@example.com', '8095550104', '2026-01-10', 'ACTIVO'),
    (N'María', N'Fernández', N'maria.fernandez@example.com', '8095550105', '2026-01-10', 'ACTIVO'),
    (N'Pedro', N'Castillo', N'pedro.castillo@example.com', '8095550106', '2026-01-10', 'ACTIVO'),
    (N'Laura', N'Santos', N'laura.santos@example.com', '8095550107', '2026-01-10', 'ACTIVO'),
    (N'Diego', N'Ramírez', N'diego.ramirez@example.com', '8095550108', '2026-01-10', 'ACTIVO'),
    (N'Sofía', N'Núñez', N'sofia.nunez@example.com', '8095550109', '2026-01-10', 'ACTIVO'),
    (N'Andrés', N'Vargas', N'andres.vargas@example.com', '8095550110', '2026-01-10', 'ACTIVO');
GO

INSERT INTO Objetivos (nombre, descripcion) VALUES
    (N'Mejorar resistencia', N'Aumentar la capacidad aeróbica'),
    (N'Ganar fuerza', N'Incrementar fuerza general'),
    (N'Aumentar masa muscular', N'Favorecer la hipertrofia'),
    (N'Mejorar movilidad', N'Ampliar rango de movimiento'),
    (N'Desarrollar flexibilidad', N'Mejorar elasticidad muscular'),
    (N'Mejorar postura', N'Fortalecer patrones posturales'),
    (N'Aumentar coordinación', N'Mejorar control motor'),
    (N'Crear hábito de ejercicio', N'Establecer una rutina sostenible'),
    (N'Mejorar estabilidad', N'Trabajar equilibrio y control'),
    (N'Preparación física general', N'Mejorar condición física integral');
GO

INSERT INTO PlanesEntrenamiento (nombre, nivel, dias_por_semana) VALUES
    (N'Inicio integral', 'PRINCIPIANTE', 3),
    (N'Fuerza básica', 'PRINCIPIANTE', 3),
    (N'Resistencia progresiva', 'INTERMEDIO', 4),
    (N'Movilidad y control', 'PRINCIPIANTE', 2),
    (N'Hipertrofia inicial', 'INTERMEDIO', 4),
    (N'Fuerza avanzada', 'AVANZADO', 5),
    (N'Circuito funcional', 'INTERMEDIO', 3),
    (N'Acondicionamiento general', 'PRINCIPIANTE', 3),
    (N'Estabilidad y core', 'INTERMEDIO', 3),
    (N'Cuerpo completo avanzado', 'AVANZADO', 5);
GO

INSERT INTO Ejercicios (nombre, grupo_muscular, peso) VALUES
    (N'Sentadilla', 'PIERNAS', N'Peso corporal'),
    (N'Zancadas', 'PIERNAS', N'Mancuernas'),
    (N'Peso muerto rumano', 'PIERNAS', N'Barra'),
    (N'Flexiones', 'PECHO', N'Peso corporal'),
    (N'Press de pecho', 'PECHO', N'Mancuernas'),
    (N'Remo con mancuerna', 'ESPALDA', N'Mancuernas'),
    (N'Jalón al pecho', 'ESPALDA', N'Polea'),
    (N'Press militar', 'HOMBROS', N'Mancuernas'),
    (N'Plancha', 'CORE', N'Colchoneta'),
    (N'Puente de glúteos', 'PIERNAS', N'Colchoneta'),
    (N'Saltos de cuerda', 'CARDIO', N'Cuerda'),
    (N'Burpees', 'CUERPO COMPLETO', N'Peso corporal');
GO

INSERT INTO ClienteObjetivo (cliente_id, objetivo_id, fecha_inicio) VALUES
    (1, 2, '2026-02-01'),
    (1, 8, '2026-02-01'),
    (2, 1, '2026-02-01'),
    (3, 3, '2026-02-01'),
    (3, 4, '2026-02-01'),
    (4, 6, '2026-02-01'),
    (5, 10, '2026-02-01'),
    (5, 9, '2026-02-01'),
    (6, 2, '2026-02-01'),
    (7, 5, '2026-02-01'),
    (8, 7, '2026-02-01'),
    (8, 1, '2026-02-01'),
    (9, 8, '2026-02-01'),
    (10, 3, '2026-02-01'),
    (10, 9, '2026-02-01');
GO

INSERT INTO PlanEjercicio (plan_id, ejercicio_id, series, repeticiones) VALUES
    (1, 1, 3, 12),
    (1, 4, 3, 10),
    (1, 9, 3, 20),
    (2, 1, 4, 8),
    (2, 5, 3, 10),
    (2, 6, 3, 12),
    (3, 11, 4, 20),
    (3, 12, 3, 10),
    (4, 9, 3, 20),
    (4, 10, 3, 15),
    (5, 3, 4, 10),
    (5, 5, 4, 12),
    (5, 7, 4, 12),
    (6, 3, 5, 6),
    (6, 8, 5, 8),
    (7, 2, 3, 12),
    (7, 12, 3, 8),
    (8, 1, 3, 15),
    (8, 11, 3, 20),
    (9, 9, 4, 20),
    (9, 10, 4, 15),
    (10, 3, 5, 8),
    (10, 6, 5, 10),
    (10, 8, 4, 8);
GO

INSERT INTO ClientePlan (cliente_id, plan_id, fecha_inicio, fecha_fin) VALUES
    (1, 1, '2026-02-01', '2026-04-30'),
    (1, 2, '2026-05-01', NULL),
    (2, 3, '2026-02-01', NULL),
    (3, 5, '2026-02-01', NULL),
    (4, 4, '2026-02-01', NULL),
    (5, 8, '2026-02-01', '2026-04-30'),
    (5, 9, '2026-05-01', NULL),
    (6, 6, '2026-02-01', NULL),
    (7, 4, '2026-02-01', NULL),
    (8, 7, '2026-02-01', NULL),
    (9, 1, '2026-02-01', NULL),
    (10, 10, '2026-02-01', NULL);
GO

