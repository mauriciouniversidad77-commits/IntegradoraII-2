-- ===============================================================
-- Resgistros base para el uso de catalogos para  (Gestor Academico para Mobiliario) --
-- ===============================================================
-- ===============================================================
-- Usar la Base de datos --
-- ===============================================================
USE db_gam;

-- ===============================================================
-- Registros division academicas --
-- ===============================================================
INSERT INTO tbl_div_academica (division_academica) VALUES
('Tecnologías de la Información'),
('Metal-Mecanica'),
('Alimentos y Bebidas');

-- ===============================================================
-- Registros Carreras --
-- ===============================================================
INSERT INTO tbl_carreras (carrera_descripcion, id_div_academica) VALUES
('ENTORNOS VIRTUALES Y NEGOCIOS DIGITALES', 1),
('INFRAESTRUCTURA DE REDES DIGITALES', 1),
('DESARROLLO DE SOFTWARE MULTIPLATAFORMA', 1),
('INTELIGENCIA ARTIFICIAL', 1),
('CIENCIA DE DATOS', 1),
('SISTEMAS DE MANUFACTURA FLEXIBLE', 2),
('OPTOMECATRÓNICA', 2),
('AUTOMATIZACIÓN', 2);

-- ===============================================================
-- Registros Grupos --
-- ===============================================================
INSERT INTO tbl_grupos (grupo, descripcion_grupo,no_cuatrimestre,id_carrera) VALUES
('DSM81D','grupo D',8,3),
('EVN81A','grupo A',8,1),
('IRD81B','grupo B',8,2),
('DSM81C','grupo C',8,3),
('DSM81D','grupo D',8,3);

-- ===============================================================
-- Registros tabla Persona --
-- ===============================================================
INSERT INTO tbl_personas (nombre, apellido_paterno, apellido_materno, correo, telefono, fecha_nacimiento, direccion) VALUES
('Juan', 'Pérez', 'García', 'juan.perez@email.com', '555-0101', '1990-05-15', 'Calle Falsa 123, CDMX'),
('María', 'Rodríguez', 'López', 'm.rodriguez@email.com', '555-0202', '1985-10-22', 'Av. Siempre Viva 742, Guadalajara'),
('Carlos', 'Sánchez', 'Ramírez', 'csanchez@email.com', '555-0303', '1992-01-10', 'Paseo de la Reforma 50, CDMX'),
('Ana', 'Martínez', 'Díaz', 'ana.mtz@email.com', '555-0404', '1998-07-30', 'Calle Luna 12, Monterrey'),
('Luis', 'Gómez', 'Morales', 'lgomez@email.com', '555-0505', '1975-12-05', 'Av. Juárez 100, Puebla'),
('Elena', 'Vázquez', 'Silva', 'elena.vaz@email.com', '555-0606', '1993-03-18', 'Calle Sol 45, Querétaro'),
('Ricardo', 'Castro', 'Núñez', 'rcastro@email.com', '555-0707', '1988-11-12', 'Blvd. Hidalgo 200, León'),
('Sofía', 'Herrera', 'Ortiz', 'sofia.h@email.com', '555-0808', '1995-09-25', 'Calle Naranjo 8, Mérida'),
('Fernando', 'Rojas', 'Mejía', 'fer.rojas@email.com', '555-0909', '1980-06-14', 'Av. Insurgentes 30, CDMX'),
('Lucía', 'Torres', 'Blanco', 'lucia.t@email.com', '555-1010', '2000-02-28', 'Calle Pino 15, Toluca'),
('Rodolfo', 'Dominguez', 'Cabrera', 'rodo@email.com', '555-1010', '2000-02-28', 'Calle Pino 15, Toluca');

-- ===============================================================
-- Registros tabla Administrativos--
-- ===============================================================
INSERT INTO tbl_administrativos (id_persona, id_contrato, id_div_academica) VALUES
(1, 'Base', 1),     -- Juan Pérez (Persona 1) con contrato de Base en la División 1
(2, 'Temporal', 2), -- María Rodríguez (Persona 2) con contrato Temporal en la División 2
(3, 'Base', 1),     -- Carlos Sánchez (Persona 3) con contrato de Base en la División 1
(4, 'Temporal', 3); -- Ana Martínez (Persona 4) con contrato Temporal en la División 3

-- ===============================================================
-- Registros tabla Alumnos--
-- ===============================================================
INSERT INTO tbl_alumnos (id_persona, id_grupo) VALUES
(5, 1),  -- Luis Gómez (Persona 5) en el Grupo 1
(6, 1),  -- Elena Vázquez (Persona 6) en el Grupo 1
(7, 2),  -- Ricardo Castro (Persona 7) en el Grupo 2
(8, 2),  -- Sofía Herrera (Persona 8) en el Grupo 2
(9, 3),  -- Fernando Rojas (Persona 9) en el Grupo 3
(10, 3); -- Lucía Torres (Persona 10) en el Grupo 3

-- ===============================================================
-- Registros tabla Usuarios--
-- ===============================================================
INSERT INTO tbl_usuarios 
(id_persona, matricula, password_hash, id_rol, id_turno, id_estatus) 
VALUES

-- Administrativos (id_persona 1 al 4)
(1, '2024ADM01', SHA2('321',256), 'Administrador', 'Matutino', 'Activo'),
(2, '2024COR02', SHA2('321',256), 'Coordinador',  'Matutino', 'Activo'),
(3, '2024ADM03', SHA2('321',256), 'Docente',      'Matutino', 'Activo'),
(4, '2024COR04', SHA2('321',256), 'Docente',      'Vespertino', 'Activo'),
(11, 'admin', SHA2('123',256), 'Administrador', 'Despresurizado', 'Activo'),

-- Alumnos (id_persona 5 al 10)
(5,  '2024ALU05', SHA2('123',256), 'Alumno', 'Matutino', 'Activo'),
(6,  '2024ALU06', SHA2('123',256), 'Alumno', 'Matutino', 'Activo'),
(7,  '2024ALU07', SHA2('123',256), 'Alumno', 'Matutino', 'Activo'),
(8,  '2024ALU08', SHA2('123',256), 'Alumno', 'Vespertino', 'Activo'),
(9,  '2024ALU09', SHA2('123',256), 'Alumno', 'Vespertino', 'Activo'),
(10, '2024ALU10', SHA2('123',256), 'Alumno', 'Despresurizado', 'Activo');


-- ===============================================================
-- Registros de Edificios --
-- ===============================================================
INSERT INTO tbl_edificios (nombre,id_div_academica,ubicacion,pisos,total_salones,id_estatus) VALUES
('Edificio D',1,'Entre edifico C y E',2,16,1),
('Edificio E',1,'Entre edifico D y F',2,16,1),
('Edificio F',1,'Entre edifico E y G',2,16,1);


-- ===============================================================
-- Registros tabla Salones--
-- ===============================================================
INSERT INTO tbl_salones (id_edificio, id_tipo_salon, nombre, capacidad_personas, id_estatus) VALUES
(1, 'Salon', 'Aula A-101', 40, 'Activo'),
(1, 'Salon', 'Aula A-102', 40, 'Activo'),
(1, 'Laboratorio', 'Lab de Cómputo 1', 25, 'Activo'),
(2, 'Salon', 'Aula B-201', 35, 'Activo'),
(2, 'Laboratorio', 'Lab de Química', 20, 'Activo'),
(2, 'Sala', 'Sala de Juntas B', 12, 'Activo'),
(3, 'Salon', 'Aula C-301', 50, 'Activo'),
(3, 'Sala', 'Auditorio Chico', 80, 'Activo'),
(3, 'Laboratorio', 'Lab de Física', 20, 'Inactivo'),
(1, 'Salon', 'Aula A-201', 30, 'Eliminado');

-- ===============================================================
-- Registros tabla Inventario Salon / Administrativ--
-- ===============================================================
INSERT INTO tbl_inventario (
    id_salon,
    id_mobiliario,
    id_edificio,
    id_ubicacion,
    id_tipo_mobi,
    id_categoria_mobi,
    id_estatus,
    id_estatus_actual,
    observaciones
) VALUES
(1, 'MOB001', 1, 'Edificio', 'Silla', 'Papelería', 'Activo', 'Disponible', 'Silla ergonómica para oficina'),
(1, 'MOB002', 1, 'Edificio', 'Mesa', 'Papelería', 'Activo', 'En uso', 'Mesa de trabajo para dos personas'),
(2, 'MOB003', 2, 'Administracion', 'Pizarron', 'Papelería', 'Activo', 'Disponible', 'Pizarrón blanco con marcador'),
(2, 'MOB004', 2, 'Administracion', 'Ventana', 'Eléctrico', 'Inactivo', 'En uso', 'Ventana con persiana'),
(3, 'MOB005', 1, 'Edificio', 'Cañon', 'Tecnología', 'Activo', 'Disponible', 'Cañón para presentaciones'),
(3, 'MOB006', 3, 'Edificio', 'Pantalla', 'Tecnología', 'Activo', 'En uso', 'Pantalla de proyección 50 pulgadas'),
(1, 'MOB007', 1, 'Administracion', 'Extension', 'Cables', 'Activo', 'Disponible', 'Extensión múltiple 6 tomas'),
(1, 'MOB008', 2, 'Administracion', 'HDMI', 'Cables', 'Activo', 'Disponible', 'Cable HDMI 2 metros'),
(2, 'MOB009', 3, 'Edificio', 'Proyector', 'Tecnología', 'Inactivo', 'En uso', 'Proyector en mantenimiento'),
(2, 'MOB010', 2, 'Edificio', 'Silla', 'Papelería', 'Activo', 'En uso', 'Silla de oficina ajustable'),
(3, 'MOB011', 1, 'Administracion', 'Mesa', 'Papelería', 'Activo', 'Disponible', 'Mesa de reuniones pequeña'),
(3, 'MOB012', 2, 'Edificio', 'Ventana', 'Eléctrico', 'Eliminado', 'Disponible', 'Ventana dañada, pendiente reemplazo'),
(1, 'MOB013', 3, 'Administracion', 'Cañon', 'Tecnología', 'Activo', 'En uso', 'Cañón portátil'),
(2, 'MOB014', 1, 'Edificio', 'Pantalla', 'Tecnología', 'Activo', 'Disponible', 'Pantalla de escritorio'),
(3, 'MOB015', 2, 'Administracion', 'Extension', 'Cables', 'Activo', 'En uso', 'Extensión de 10 metros');


-- ===============================================================
-- Registros tabla Reportes mobiliario--
-- ===============================================================
INSERT INTO tbl_reportes_mobiliario (id_usuario, id_inventario, id_tipo_reporte, descripcion, id_prioridad, id_estatus_reporte) VALUES
-- Reportes de Alumnos (Usuarios 5-10) sobre mobiliario de salones
(5, 1, 'Vandalismo (Rayones/Grafiti)', 'Pizarrón del aula A101 tiene rayones de marcador permanente.', 'Baja', 'Pendiente'),
(6, 2, 'Daño por uso (Desgaste)', 'La silla A101S01 tiene los tornillos de la base flojos.', 'Media', 'En Revisión'),
(7, 3, 'Rotura / Fractura', 'Pata de mesa quebrada por impacto accidental.', 'Alta', 'En Reparación'),
(8, 4, 'Mobiliario Faltante', 'El cañón proyector no se encuentra en el soporte del techo.', 'Critica', 'Pendiente'),
(9, 5, 'Rotura / Fractura', 'Cable HDMI con los pines doblados, no da señal.', 'Media', 'Solucionado'),

-- Reportes de Administrativos (Usuarios 1-4)
(1, 6, 'Daño por uso (Desgaste)', 'Silla ejecutiva ya no mantiene la altura, el pistón falla.', 'Baja', 'En Revisión'),
(2, 7, 'Mobiliario Excedente', 'Hay una silla de más en la oficina que pertenece al salón B204.', 'Baja', 'Solucionado'),
(3, 8, 'Rotura / Fractura', 'Extensión eléctrica con cables expuestos cerca del enchufe.', 'Alta', 'Baja Definitiva'),
(4, 11, 'Vandalismo (Rayones/Grafiti)', 'Grafiti detectado en el respaldo del asiento del docente.', 'Baja', 'Rechazado'),

-- Más reportes variados
(10, 10, 'Rotura / Fractura', 'Paleta de la silla desprendida totalmente.', 'Media', 'En Reparación'),
(5, 12, 'Daño por uso (Desgaste)', 'Lente del cañón muy sucio, la imagen se ve borrosa.', 'Baja', 'En Revisión'),
(1, 13, 'Mobiliario Faltante', 'No se encuentra el adaptador HDMI a VGA en la sala de juntas.', 'Alta', 'Pendiente'),
(6, 9, 'Rotura / Fractura', 'Vidrio de la ventana del salón C307 estrellado.', 'Critica', 'En Reparación'),
(2, 14, 'Daño por uso (Desgaste)', 'Silla con base rota, imposible de usar.', 'Alta', 'Baja Definitiva'),
(3, 15, 'Vandalismo (Rayones/Grafiti)', 'Pizarrón de corcho con perforaciones por vandalismo.', 'Baja', 'Pendiente');

-- ===============================================================
-- Registros tabla Historico Reporte--
-- ===============================================================

INSERT INTO tbl_historial_reporte (id_reporte, id_usuario, id_estatus_reporte_ant, id_estatus_reporte_new, comentario) VALUES
-- Seguimiento al Reporte 1 (Pizarrón rayado)
(1, 1, 'Pendiente', 'En Revisión', 'Se inspeccionó el pizarrón; se intentará limpiar con solvente especial.'),
(1, 1, 'En Revisión', 'Solucionado', 'Limpieza exitosa, el pizarrón quedó como nuevo.'),

-- Seguimiento al Reporte 2 (Silla floja)
(2, 2, 'Pendiente', 'En Revisión', 'Personal de mantenimiento validó que los tornillos están barridos.'),
(2, 2, 'En Revisión', 'En Reparación', 'Se envió al taller de carpintería para cambio de tornillería.'),

-- Seguimiento al Reporte 3 (Mesa quebrada)
(3, 1, 'Pendiente', 'En Revisión', 'Daño estructural confirmado por impacto.'),
(3, 1, 'En Revisión', 'En Reparación', 'Se aplicará soldadura en la base metálica.'),
(3, 1, 'En Reparación', 'Solucionado', 'Mesa reparada y retornada al aula A101.'),

-- Seguimiento al Reporte 4 (Cañón faltante)
(4, 3, 'Pendiente', 'En Revisión', 'Revisando cámaras de seguridad para localizar el equipo.'),
(4, 3, 'En Revisión', 'Rechazado', 'El cañón estaba en resguardo en la oficina del coordinador, no faltaba.'),

-- Seguimiento al Reporte 8 (Extensión eléctrica dañada)
(8, 2, 'Pendiente', 'En Revisión', 'Riesgo eléctrico detectado por cables expuestos.'),
(8, 2, 'En Revisión', 'Baja Definitiva', 'No es reparable de forma segura. Se procede a desechar.'),

-- Seguimiento al Reporte 5 (Cable HDMI)
(5, 4, 'Pendiente', 'En Revisión', 'Se probó con varios monitores y falla.'),
(5, 4, 'En Revisión', 'Solucionado', 'Cable reemplazado por uno nuevo del almacén.'),

-- Seguimiento al Reporte 9 (Grafiti)
(9, 1, 'Pendiente', 'Rechazado', 'El usuario reportó un dibujo que es parte del diseño original del mueble.'),

-- Seguimiento al Reporte 10 (Paleta desprendida)
(10, 2, 'Pendiente', 'En Revisión', 'La paleta está totalmente separada de la estructura.'),
(10, 2, 'En Revisión', 'En Reparación', 'Se requiere remachado industrial.'),

-- Seguimiento al Reporte 13 (Ventana rota)
(13, 3, 'Pendiente', 'En Revisión', 'Se acordonó el área para evitar accidentes con los vidrios.'),
(13, 3, 'En Revisión', 'En Reparación', 'Presupuestando el cambio de cristal con proveedor externo.'),

-- Seguimiento al Reporte 14 (Silla base rota)
(14, 1, 'Pendiente', 'En Revisión', 'La base de plástico se cristalizó y rompió.'),
(14, 1, 'En Revisión', 'Baja Definitiva', 'La estructura de plástico no permite soldadura ni pegado.'),

-- Registro adicional de flujo rápido
(6, 4, 'Pendiente', 'En Revisión', 'Revisando el sistema de elevación de la silla ejecutiva.');

-- ===============================================================
-- Registros tabla reservaciones--
-- ===============================================================
INSERT INTO tbl_reservaciones (id_usuario, id_salon, fecha_hora, estatus) VALUES
(1, 1, '2026-02-12 10:00:00', 'Pendiente'),
(2, 4, '2026-02-13 08:30:00', 'Activo'),
(5, 7, '2026-02-14 12:00:00', 'Pendiente'),
(8, 8, '2026-02-15 09:00:00', 'Activo'),
(3, 2, '2026-02-16 14:00:00', 'Rechazado'),
(6, 3, '2026-02-10 11:00:00', 'Finalizado');

-- ===============================================================
-- Registros tabla prestamos--
-- ===============================================================
INSERT INTO tbl_prestamos_mobiliario 
(id_usuario, id_inventario, fecha_salida, fecha_devolucion_prevista, fecha_devolucion_real, estatus_prestamo, observaciones_salida, observaciones_entrada) 
VALUES
(1, 1, '2024-05-01 09:00:00', '2024-05-01 18:00:00', '2024-05-01 17:45:00', 'Devuelto', 'Silla de oficina estándar', 'Regresó limpia'),
(2, 2, '2024-05-02 10:00:00', '2024-05-05 10:00:00', '2024-05-05 09:30:00', 'Devuelto', 'Mesa plegable para evento', 'Sin novedad'),
(3, 3, '2024-05-10 08:30:00', '2024-05-10 15:00:00', NULL, 'Activo', 'Proyector Epson', NULL),
(1, 4, '2024-05-12 11:00:00', '2024-05-13 11:00:00', NULL, 'Atrasado', 'Laptop Dell Latitud', 'El usuario no se ha presentado'),
(4, 5, '2024-05-14 09:00:00', '2024-05-14 18:00:00', '2024-05-14 18:10:00', 'Devuelto', 'Tablón de madera', 'Regresa con rayón leve'),
(5, 6, '2024-05-15 07:00:00', '2024-05-15 14:00:00', '2024-05-15 13:50:00', 'Devuelto', 'Silla ergonómica', 'Ok'),
(2, 7, '2024-05-16 12:00:00', '2024-05-17 12:00:00', NULL, 'Activo', 'Pantalla LED 40"', NULL),
(3, 8, '2024-05-18 09:00:00', '2024-05-18 17:00:00', '2024-05-18 16:30:00', 'Devuelto', 'Bocina Bluetooth', 'Cargador incluido'),
(1, 9, '2024-05-19 10:00:00', '2024-05-20 10:00:00', NULL, 'Activo', 'Escritorio móvil', NULL),
(4, 10, '2024-05-21 08:00:00', '2024-05-21 16:00:00', '2024-05-21 16:05:00', 'Devuelto', 'Sillón puff', 'Ligeramente sucio'),
(5, 11, '2024-05-22 13:00:00', '2024-05-23 13:00:00', NULL, 'Extraviado', 'Tablet iPad', 'No responde llamadas'),
(2, 12, '2024-05-23 09:00:00', '2024-05-23 18:00:00', '2024-05-23 17:50:00', 'Devuelto', 'Extensión eléctrica 10m', 'Correcto'),
(3, 13, '2024-05-24 10:00:00', '2024-05-24 15:00:00', NULL, 'Activo', 'Pintarrón móvil', NULL),
(1, 14, '2024-05-25 11:00:00', '2024-05-25 14:00:00', '2024-05-25 14:15:00', 'Devuelto', 'Micrófono inalámbrico', 'Sin pilas'),
(4, 15, '2024-05-26 09:00:00', '2024-05-26 18:00:00', NULL, 'Eliminado', 'Estante metálico', NULL);