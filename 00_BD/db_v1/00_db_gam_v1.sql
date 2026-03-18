-- ===============================================================
-- Crear la base de datos GAM (Gestor Academico para Mobiliario)--
-- ===============================================================
DROP DATABASE IF EXISTS db_gam;

CREATE DATABASE IF NOT EXISTS db_gam;

-- ===============================================================
-- Usar la Base de datos --
-- ===============================================================
USE db_gam;

-- ===============================================================
-- Crear tabla Division Academica--
-- ===============================================================
CREATE TABLE tbl_div_academica (
    id_div_academica INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    division_academica VARCHAR(45) NOT NULL
);

-- ===============================================================
-- Crear tabla Carreras --
-- ===============================================================
CREATE TABLE tbl_carreras (
    id_carrera INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    carrera_descripcion VARCHAR(50) NOT NULL,
	id_div_academica INT NOT NULL,
	FOREIGN KEY (id_div_academica) REFERENCES tbl_div_academica(id_div_academica)
);

-- ===============================================================
-- Crear tabla Grupos Alumnos --
-- ===============================================================
CREATE TABLE tbl_grupos (
    id_grupo INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	grupo VARCHAR(50) NOT NULL,
    descripcion_grupo VARCHAR(50) NOT NULL,
	no_cuatrimestre INT NOT NULL,
	id_carrera INT NOT NULL,
	FOREIGN KEY (id_carrera) REFERENCES tbl_carreras(id_carrera)
);

-- ===============================================================
-- Crear tabla Persona --
-- ===============================================================
CREATE TABLE tbl_personas(
	id_persona INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	nombre VARCHAR(50) NOT NULL,
	apellido_paterno VARCHAR(50) NOT NULL,
	apellido_materno VARCHAR(50),
	correo VARCHAR(100) NOT NULL UNIQUE,
	telefono VARCHAR(50) NOT NULL,
	fecha_nacimiento DATE NOT NULL,
	direccion VARCHAR(100) NOT NULL
);

-- ===============================================================
-- Crear tabla Administrativos --
-- ===============================================================

CREATE TABLE tbl_administrativos(
    id_administrativo INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL UNIQUE,
    id_contrato ENUM(
        'Base',
        'Temporal'
    ) NOT NULL,
    id_div_academica INT NOT NULL,
	FOREIGN KEY (id_persona) REFERENCES tbl_personas(id_persona) ON DELETE CASCADE ON UPDATE CASCADE,
	FOREIGN KEY (id_div_academica) REFERENCES tbl_div_academica(id_div_academica)   
);

-- ===============================================================
-- Crear tabla Alumnos --
-- ===============================================================

CREATE TABLE tbl_alumnos(
    id_alumno INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    id_grupo INT NOT NULL,
    FOREIGN KEY (id_persona) REFERENCES tbl_personas(id_persona) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_grupo) REFERENCES tbl_grupos(id_grupo)
);
-- ===============================================================
-- Crear tabla Usuarios --
-- ===============================================================

CREATE TABLE tbl_usuarios(
    id_usuario INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    matricula VARCHAR(50) NOT NULL UNIQUE,
    password_hash CHAR(64) NOT NULL,
	id_rol ENUM(
        'Administrador',
        'Coordinador',
        'Docente',
		'Alumno'
    ) NOT NULL,
	id_turno ENUM(
        'Matutino',
        'Vespertino',
        'Despresurizado'
    ) NOT NULL,
    id_estatus ENUM(
        'Activo',
        'Inactivo',
        'Eliminado'
    ) NOT NULL,
    FOREIGN KEY (id_persona) REFERENCES tbl_personas(id_persona) ON DELETE CASCADE ON UPDATE CASCADE
);

-- ===============================================================
-- Crear tabla Edificios --
-- ===============================================================

CREATE TABLE tbl_edificios(
	id_edificio INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
	id_div_academica INT NOT NULL,
	ubicacion VARCHAR(150) NOT NULL,
	pisos INT NOT NULL,
	total_salones INT NOT NULL,
	id_estatus ENUM(
        'Activo',
        'Inactivo',
        'Eliminado'
    ) NOT NULL,
	FOREIGN KEY (id_div_academica) REFERENCES tbl_div_academica(id_div_academica),
	FOREIGN KEY (id_div_academica) REFERENCES tbl_div_academica(id_div_academica)
);

-- ===============================================================
-- Crear tabla Salones --
-- ===============================================================

CREATE TABLE tbl_salones(
	id_salon INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_edificio INT NOT NULL,
	id_tipo_salon ENUM(
        'Salon',
        'Laboratorio',
        'Sala'
    ) NOT NULL,
	nombre VARCHAR(50) NOT NULL UNIQUE,
	capacidad_personas INT NOT NULL,
	id_estatus ENUM(
        'Activo',
        'Inactivo',
        'Eliminado'
    ) NOT NULL,
	FOREIGN KEY (id_edificio) REFERENCES tbl_edificios(id_edificio) ON DELETE CASCADE ON UPDATE CASCADE
);

-- ===============================================================
-- Crear tabla Inventario Salon / Administrativo--
-- ===============================================================
CREATE TABLE tbl_inventario (
    id_inventario INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_salon INT NOT NULL,
    id_mobiliario VARCHAR(10) NOT NULL,
	id_edificio INT NOT NULL,
	id_ubicacion ENUM('Edificio','Administracion'),
	id_tipo_mobi ENUM(
        'Silla',
        'Mesa',
        'Pizarron',
		'Ventana',
		'Cañon',
		'Pantalla',
		'Extension',
		'HDMI',
		'Proyector'
    ) NOT NULL,
	id_categoria_mobi ENUM(
        'Tecnología',
        'Cables',
        'Eléctrico',
		'Papelería'
    ) NOT NULL,
	id_estatus ENUM(
        'Activo',
        'Inactivo',
        'Eliminado'
    ) NOT NULL,
	id_estatus_actual ENUM(
        'Disponible',
        'En uso'
    ) NOT NULL,
    observaciones TEXT,
    FOREIGN KEY (id_salon) REFERENCES tbl_salones(id_salon) ON DELETE CASCADE ON UPDATE CASCADE,
	FOREIGN KEY (id_edificio) REFERENCES tbl_edificios(id_edificio) ON DELETE CASCADE ON UPDATE CASCADE
);


-- ===============================================================
-- Crear tabla Reportes mobiliario --
-- ===============================================================

CREATE TABLE tbl_reportes_mobiliario (
    id_reporte INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_inventario INT NOT NULL,
    id_tipo_reporte ENUM(
        'Daño por uso (Desgaste)',
        'Rotura / Fractura',
        'Vandalismo (Rayones/Grafiti)',
		'Mobiliario Faltante',
		'Mobiliario Excedente'
    ) NOT NULL,
    descripcion TEXT NOT NULL,
    id_prioridad ENUM(
        'Baja',
        'Media',
        'Alta',
		'Critica'
    ) NOT NULL,
    fecha_reporte TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    id_estatus_reporte ENUM(
        'Pendiente',
        'En Revisión',
        'En Reparación',
		'Solucionado',
        'Rechazado',
        'Baja Definitiva'
    ) NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES tbl_usuarios(id_usuario),
    FOREIGN KEY (id_inventario) REFERENCES tbl_inventario(id_inventario)
);

-- ===============================================================
-- Crear tabla Prestamos de mobiliario--
-- ===============================================================

CREATE TABLE tbl_prestamos_mobiliario (
    id_prestamo INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_inventario INT NOT NULL,
    fecha_salida TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_devolucion_prevista DATETIME,
    fecha_devolucion_real DATETIME NULL,
    estatus_prestamo ENUM(
        'Activo', 
        'Devuelto', 
        'Atrasado', 
        'Extraviado',
		'Eliminado'
    ) DEFAULT 'Activo',
    observaciones_salida TEXT,
    observaciones_entrada TEXT,
    FOREIGN KEY (id_usuario) REFERENCES tbl_usuarios(id_usuario),
    FOREIGN KEY (id_inventario) REFERENCES tbl_inventario(id_inventario)
);

-- ===============================================================
-- Crear tabla Historico Reporte--
-- ===============================================================
CREATE TABLE tbl_historial_reporte (
    id_historial INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_reporte INT NOT NULL,
    id_usuario INT NOT NULL,
    id_estatus_reporte_ant ENUM(
        'Pendiente',
        'En Revisión',
        'En Reparación',
		'Solucionado',
        'Rechazado',
        'Baja Definitiva'
    ) NOT NULL,
    id_estatus_reporte_new ENUM(
        'Pendiente',
        'En Revisión',
        'En Reparación',
		'Solucionado',
        'Rechazado',
        'Baja Definitiva'
    ) NOT NULL,
    comentario TEXT,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_reporte) REFERENCES tbl_reportes_mobiliario(id_reporte) ON DELETE CASCADE,
    FOREIGN KEY (id_usuario) REFERENCES tbl_usuarios(id_usuario)
);

-- ===============================================================
-- INICIO DE CAMBIOS: TABLA Y VISTA DE RESERVACIONES
-- ===============================================================
CREATE TABLE tbl_reservaciones (
    id_reserva INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_salon INT NOT NULL,
    fecha_hora DATETIME NOT NULL,
    estatus ENUM('Pendiente', 'Activo', 'Rechazado', 'Finalizado', 'Eliminado') NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES tbl_usuarios(id_usuario) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_salon) REFERENCES tbl_salones(id_salon) ON DELETE CASCADE ON UPDATE CASCADE
);

-- 1. Crear la tabla Bitácora 
CREATE TABLE tbl_bitacora (
    id_bitacora INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255) NOT NULL,
    fecha_actividad DATETIME DEFAULT CURRENT_TIMESTAMP,
    autor VARCHAR(100) DEFAULT 'Sistema'
);
