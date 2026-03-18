-- ===============================================================
-- Modulo Inventario Reportes --
-- ===============================================================
-- ===============================================================
-- Usar la Base de datos --
-- ===============================================================
USE db_gam;

-- ===============================================================
-- Vista tabla Inventario Greportes --
-- ===============================================================
CREATE OR REPLACE VIEW view_prestamos_inventario AS (
SELECT 
r.id_prestamo,
u.id_rol,
u.matricula,
i.id_mobiliario,
r.fecha_salida,
r.fecha_devolucion_prevista,
r.fecha_devolucion_real,
r.estatus_prestamo,
r.observaciones_salida,
u.id_turno,
CONCAT(per.nombre,' ',per.apellido_paterno,' ',per.apellido_materno) AS nombre,
per.correo,
per.telefono,
r.observaciones_entrada
FROM tbl_prestamos_mobiliario AS r 
INNER JOIN tbl_usuarios AS u ON r.id_usuario = u.id_usuario
INNER JOIN tbl_inventario AS i ON r.id_inventario = i.id_inventario
LEFT JOIN tbl_personas AS per ON u.id_persona = per.id_persona
WHERE r.estatus_prestamo != 'Eliminado'
);
-- ===============================================================
-- Vista tabla Inventario Greportes --
-- ===============================================================

DELIMITER $$

CREATE TRIGGER tg_actualizar_inventario_salida
AFTER INSERT ON tbl_prestamos_mobiliario
FOR EACH ROW
BEGIN
    UPDATE tbl_inventario
    SET id_estatus_actual = 'En Uso'
    WHERE id_inventario = NEW.id_inventario;
END $$

DELIMITER ;

-- ===============================================================
-- Eliminar --
-- ===============================================================
DELIMITER $$

CREATE PROCEDURE sp_eliminar_Prestamo(
    IN p_id_prestamo INT
)
BEGIN
    UPDATE tbl_prestamos_mobiliario
    SET estatus_prestamo = 'Eliminado'
    WHERE id_inventario = p_id_prestamo;
END $$

DELIMITER ;

-- ===============================================================
-- Editar --
-- ===============================================================

DELIMITER $$

CREATE PROCEDURE sp_actualizar_estatus_prestamo(
    IN p_id_prestamo INT,
    IN p_nuevo_estatus ENUM('Activo', 'Devuelto', 'Atrasado', 'Extraviado', 'Eliminado'),
    IN p_observaciones_entrada TEXT
)
BEGIN
    -- Declaramos una variable para la fecha de devolución
    DECLARE v_fecha_devolucion DATETIME DEFAULT NULL;

    -- Si el estatus es 'Devuelto', asignamos la fecha/hora actual
    -- Si es cualquier otro estatus, la mantenemos como NULL (o lo que ya tuviera)
    IF p_nuevo_estatus = 'Devuelto' THEN
        SET v_fecha_devolucion = NOW();
    END IF;

    -- Ejecutamos la actualización
    UPDATE tbl_prestamos_mobiliario
    SET 
        estatus_prestamo = p_nuevo_estatus,
        observaciones_entrada = p_observaciones_entrada,
        fecha_devolucion_real = IF(p_nuevo_estatus = 'Devuelto', v_fecha_devolucion, fecha_devolucion_real)
    WHERE id_prestamo = p_id_prestamo;

    -- Retornamos un mensaje de éxito para verificar en consola
    SELECT 'Préstamo actualizado correctamente' AS mensaje, p_id_prestamo AS id;
END $$

DELIMITER ;

-- ===============================================================
-- Nuevo --
-- ===============================================================
DROP PROCEDURE IF EXISTS sp_insertar_prestamo;

DELIMITER //

CREATE PROCEDURE sp_insertar_prestamo(
    IN p_matricula VARCHAR(25),
    IN p_id_mobiliario_text VARCHAR(25),
    IN p_fecha_prevista DATETIME,
    IN p_obs_salida TEXT
)
BEGIN
    DECLARE v_id_usuario INT;
    DECLARE v_id_inv INT;

    -- Obtener el ID del usuario por su matrícula
    SELECT id_usuario INTO v_id_usuario 
    FROM tbl_usuarios 
    WHERE matricula = p_matricula LIMIT 1;

    -- Obtener el ID del inventario por su código de mobiliario
    -- ¡OJO AQUÍ! Asegúrate que la columna se llame id_mobiliario en tbl_inventario
    SELECT id_inventario INTO v_id_inv 
    FROM tbl_inventario 
    WHERE id_mobiliario = p_id_mobiliario_text LIMIT 1;

    -- Insertar el registro
    IF v_id_usuario IS NOT NULL AND v_id_inv IS NOT NULL THEN
        INSERT INTO tbl_prestamos_mobiliario (
            id_usuario, 
            id_inventario, 
            fecha_devolucion_prevista, 
            observaciones_salida, 
            estatus_prestamo
        )
        VALUES (v_id_usuario, v_id_inv, p_fecha_prevista, p_obs_salida, 'Activo');
        
        -- Si quieres actualizar el inventario, usa el nombre correcto de la columna
        -- Ejemplo: UPDATE tbl_inventario SET estatus = 'En Uso' WHERE id_inventario = v_id_inv;
    ELSE
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: Usuario o Mobiliario no encontrado';
    END IF;
END //

DELIMITER ;