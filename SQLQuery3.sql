
 CREATE DATABASE ReparacionesDB;
GO

USE ReparacionesDB;
GO

--Tablas--
CREATE TABLE Usuarios (
    UsuarioID INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100),
    CorreoElectronico NVARCHAR(100),
    Telefono NVARCHAR(20)
);

CREATE TABLE Equipos (
    EquipoID INT IDENTITY(1,1) PRIMARY KEY,
    TipoEquipo NVARCHAR(100),
    Modelo NVARCHAR(100),
    UsuarioID INT NULL,
    CONSTRAINT FK_Equipos_Usuarios FOREIGN KEY (UsuarioID) REFERENCES Usuarios(UsuarioID)
);

CREATE TABLE Tecnicos (
    TecnicoID INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100),
    Especialidad NVARCHAR(100)
);

CREATE TABLE Reparaciones (
    ReparacionID INT IDENTITY(1,1) PRIMARY KEY,
    EquipoID INT,
    FechaSolicitud DATE,
    Estado NVARCHAR(50),
    CONSTRAINT FK_Reparaciones_Equipos FOREIGN KEY (EquipoID) REFERENCES Equipos(EquipoID)
);

CREATE TABLE DetallesReparacion (
    DetalleID INT IDENTITY(1,1) PRIMARY KEY,
    ReparacionID INT,
    Descripcion NVARCHAR(200),
    FechaInicio DATE NULL,
    FechaFin DATE NULL,
    CONSTRAINT FK_Detalles_Reparaciones FOREIGN KEY (ReparacionID) REFERENCES Reparaciones(ReparacionID)
);

CREATE TABLE Asignaciones (
    AsignacionID INT IDENTITY(1,1) PRIMARY KEY,
    ReparacionID INT,
    TecnicoID INT,
    FechaAsignacion DATE,
    CONSTRAINT FK_Asignaciones_Reparacion FOREIGN KEY (ReparacionID) REFERENCES Reparaciones(ReparacionID),
    CONSTRAINT FK_Asignaciones_Tecnico FOREIGN KEY (TecnicoID) REFERENCES Tecnicos(TecnicoID)
);
GO

-- (CRUD) -- Usuarios
CREATE PROCEDURE sp_InsertUsuario
    @Nombre NVARCHAR(100),
    @Correo NVARCHAR(100),
    @Telefono NVARCHAR(20)
AS
BEGIN
    INSERT INTO Usuarios(Nombre, CorreoElectronico, Telefono)
    VALUES(@Nombre, @Correo, @Telefono);
END
GO
CREATE PROCEDURE sp_UpdateUsuario
    @UsuarioID INT,
    @Nombre NVARCHAR(100),
    @Correo NVARCHAR(100),
    @Telefono NVARCHAR(20)
AS
BEGIN
    UPDATE Usuarios
    SET Nombre=@Nombre, CorreoElectronico=@Correo, Telefono=@Telefono
    WHERE UsuarioID=@UsuarioID;
END
GO
CREATE PROCEDURE sp_DeleteUsuario
    @UsuarioID INT
AS
BEGIN
    DELETE FROM Usuarios WHERE UsuarioID=@UsuarioID;
END
GO
CREATE PROCEDURE sp_GetUsuarios
AS
BEGIN
    SELECT * FROM Usuarios;
END
GO

-- Equipos--

CREATE PROCEDURE sp_InsertEquipo
    @Tipo NVARCHAR(100),
    @Modelo NVARCHAR(100),
    @UsuarioID INT
AS
BEGIN
    INSERT INTO Equipos(TipoEquipo, Modelo, UsuarioID)
    VALUES(@Tipo, @Modelo, @UsuarioID);
END
GO
CREATE PROCEDURE sp_UpdateEquipo
    @EquipoID INT,
    @Tipo NVARCHAR(100),
    @Modelo NVARCHAR(100),
    @UsuarioID INT
AS
BEGIN
    UPDATE Equipos
    SET TipoEquipo=@Tipo, Modelo=@Modelo, UsuarioID=@UsuarioID
    WHERE EquipoID=@EquipoID;
END
GO
CREATE PROCEDURE sp_DeleteEquipo
    @EquipoID INT
AS
BEGIN
    DELETE FROM Equipos WHERE EquipoID=@EquipoID;
END
GO
CREATE PROCEDURE sp_GetEquipos
AS
BEGIN
    SELECT * FROM Equipos;
END
GO

-- Tecnicos--
CREATE PROCEDURE sp_InsertTecnico
    @Nombre NVARCHAR(100),
    @Especialidad NVARCHAR(100)
AS
BEGIN
    INSERT INTO Tecnicos(Nombre, Especialidad) VALUES(@Nombre, @Especialidad);
END
GO
CREATE PROCEDURE sp_UpdateTecnico
    @TecnicoID INT,
    @Nombre NVARCHAR(100),
    @Especialidad NVARCHAR(100)
AS
BEGIN
    UPDATE Tecnicos SET Nombre=@Nombre, Especialidad=@Especialidad WHERE TecnicoID=@TecnicoID;
END
GO
CREATE PROCEDURE sp_DeleteTecnico
    @TecnicoID INT
AS
BEGIN
    DELETE FROM Tecnicos WHERE TecnicoID=@TecnicoID;
END
GO
CREATE PROCEDURE sp_GetTecnicos
AS
BEGIN
    SELECT * FROM Tecnicos;
END
GO

-- Reparaciones
CREATE PROCEDURE sp_InsertReparacion
    @EquipoID INT,
    @FechaSolicitud DATE,
    @Estado NVARCHAR(50)
AS
BEGIN
    INSERT INTO Reparaciones(EquipoID, FechaSolicitud, Estado) VALUES(@EquipoID, @FechaSolicitud, @Estado);
END
GO
CREATE PROCEDURE sp_UpdateReparacion
    @ReparacionID INT,
    @EquipoID INT,
    @FechaSolicitud DATE,
    @Estado NVARCHAR(50)
AS
BEGIN
    UPDATE Reparaciones SET EquipoID=@EquipoID, FechaSolicitud=@FechaSolicitud, Estado=@Estado WHERE ReparacionID=@ReparacionID;
END
GO
CREATE PROCEDURE sp_DeleteReparacion
    @ReparacionID INT
AS
BEGIN
    DELETE FROM Reparaciones WHERE ReparacionID=@ReparacionID;
END
GO
CREATE PROCEDURE sp_GetReparaciones
AS
BEGIN
    SELECT * FROM Reparaciones;
END
GO

-- DetallesReparacion--
CREATE PROCEDURE sp_InsertDetalle
    @ReparacionID INT,
    @Descripcion NVARCHAR(200),
    @FechaInicio DATE,
    @FechaFin DATE
AS
BEGIN
    INSERT INTO DetallesReparacion(ReparacionID, Descripcion, FechaInicio, FechaFin) VALUES(@ReparacionID, @Descripcion, @FechaInicio, @FechaFin);
END
GO
CREATE PROCEDURE sp_UpdateDetalle
    @DetalleID INT,
    @ReparacionID INT,
    @Descripcion NVARCHAR(200),
    @FechaInicio DATE,
    @FechaFin DATE
AS
BEGIN
    UPDATE DetallesReparacion SET ReparacionID=@ReparacionID, Descripcion=@Descripcion, FechaInicio=@FechaInicio, FechaFin=@FechaFin WHERE DetalleID=@DetalleID;
END
GO
CREATE PROCEDURE sp_DeleteDetalle
    @DetalleID INT
AS
BEGIN
    DELETE FROM DetallesReparacion WHERE DetalleID=@DetalleID;
END
GO
CREATE PROCEDURE sp_GetDetalles
AS
BEGIN
    SELECT * FROM DetallesReparacion;
END
GO

-- Asignaciones--
CREATE PROCEDURE sp_InsertAsignacion
    @ReparacionID INT,
    @TecnicoID INT,
    @FechaAsignacion DATE
AS
BEGIN
    INSERT INTO Asignaciones(ReparacionID, TecnicoID, FechaAsignacion) VALUES(@ReparacionID, @TecnicoID, @FechaAsignacion);
END
GO
CREATE PROCEDURE sp_UpdateAsignacion
    @AsignacionID INT,
    @ReparacionID INT,
    @TecnicoID INT,
    @FechaAsignacion DATE
AS
BEGIN
    UPDATE Asignaciones SET ReparacionID=@ReparacionID, TecnicoID=@TecnicoID, FechaAsignacion=@FechaAsignacion WHERE AsignacionID=@AsignacionID;
END
GO
CREATE PROCEDURE sp_DeleteAsignacion
    @AsignacionID INT
AS
BEGIN
    DELETE FROM Asignaciones WHERE AsignacionID=@AsignacionID;
END
GO
CREATE PROCEDURE sp_GetAsignaciones
AS
BEGIN
    SELECT * FROM Asignaciones;
END
GO
