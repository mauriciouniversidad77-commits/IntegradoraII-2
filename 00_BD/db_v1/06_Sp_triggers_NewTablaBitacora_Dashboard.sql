
-- CONTADOR DE INVENTARIOtotal
DELIMITER //

CREATE PROCEDURE spTotalInventario ()
BEGIN
    SELECT COUNT(*) AS totalMobiliario
    FROM tbl_inventario;
END //

DELIMITER ;


-- call spTotalInventario();

-- /////////////////////////////////////////
-- Contador Usuarios
DELIMITER //

CREATE PROCEDURE spTotalUsuarios()
BEGIN
    SELECT COUNT(*) AS totalUsuarios
    FROM tbl_usuarios;
END //

DELIMITER ;

-- call spTotalUsuarios();

-- )))))))))))))))))))))))))))))))
-- Contador Reportes Generados

DELIMITER //

DELIMITER //

CREATE PROCEDURE spTotalReportes()
BEGIN
    SELECT COUNT(*) AS reportesSemanal
    FROM tbl_historial_reporte
    WHERE fecha >= DATE_SUB(CURDATE(), INTERVAL 7 DAY);
END //

DELIMITER ;


-- call spTotalReportes()

-- #########################################################
-- Contar reservaciones activas

DELIMITER //

CREATE PROCEDURE spContarReservacionesActivas()
BEGIN
    SELECT COUNT(*) AS Activas
    FROM tbl_reservaciones
    WHERE estatus  = 'Activo';
END //

DELIMITER ;


call spContarReservacionesActivas()



-- ************************************************************
-- historial




DELIMITER //

DROP TRIGGER IF EXISTS trg_nueva_reservacion //

CREATE TRIGGER trg_nueva_reservacion
AFTER INSERT ON tbl_reservaciones
FOR EACH ROW
BEGIN
    DECLARE v_nombre_salon VARCHAR(50);
    DECLARE v_autor VARCHAR(100);
    
    SELECT nombre INTO v_nombre_salon FROM tbl_salones WHERE id_salon = NEW.id_salon;
    
    SELECT CONCAT(u.matricula, ' - ', p.nombre, ' ', p.apellido_paterno) INTO v_autor
    FROM tbl_usuarios u
    INNER JOIN tbl_personas p ON u.id_persona = p.id_persona
    WHERE u.id_usuario = NEW.id_usuario;
    
    INSERT INTO tbl_bitacora (titulo, descripcion, autor)
    VALUES ('Nueva reservación', CONCAT('Se reservó el salón: ', v_nombre_salon, ' para la fecha: ', NEW.fecha_hora), v_autor);
END //


-- 2. Actualizamos el Trigger de Nuevo Reporte
DROP TRIGGER IF EXISTS trg_nuevo_reporte //

CREATE TRIGGER trg_nuevo_reporte
AFTER INSERT ON tbl_reportes_mobiliario
FOR EACH ROW
BEGIN
    DECLARE v_autor VARCHAR(100);
    
    -- Buscamos la matrícula y el nombre
    SELECT CONCAT(u.matricula, ' - ', p.nombre, ' ', p.apellido_paterno) INTO v_autor
    FROM tbl_usuarios u
    INNER JOIN tbl_personas p ON u.id_persona = p.id_persona
    WHERE u.id_usuario = NEW.id_usuario;
    
    -- Guardamos en la bitácora INCLUYENDO al autor
    INSERT INTO tbl_bitacora (titulo, descripcion, autor)
    VALUES ('Nuevo reporte creado', CONCAT('Tipo: ', NEW.id_tipo_reporte), v_autor);
END //

DELIMITER ;



DELIMITER //

DROP PROCEDURE IF EXISTS spActividadReciente //

CREATE PROCEDURE spActividadReciente()
BEGIN
    SELECT titulo, descripcion, fecha_actividad, autor
    FROM tbl_bitacora
    ORDER BY fecha_actividad DESC
    LIMIT 5;
END //

DELIMITER ;
