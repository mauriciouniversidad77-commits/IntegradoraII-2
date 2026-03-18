USE db_gam;

CREATE OR REPLACE VIEW v_salones_edificios AS
SELECT 
    s.id_salon,
    s.nombre AS nombre_salon,
    e.nombre AS nombre_edificio
FROM tbl_salones s
INNER JOIN tbl_edificios e ON s.id_edificio = e.id_edificio
WHERE s.id_estatus = 'Activo' AND e.id_estatus = 'Activo';

CREATE OR REPLACE VIEW v_reservaciones_detalle AS
SELECT 
    r.id_reserva,
    r.fecha_hora,
    r.estatus,
    u.matricula,
    s.nombre AS nombre_salon,
    e.nombre AS nombre_edificio
FROM tbl_reservaciones r
INNER JOIN tbl_usuarios u ON r.id_usuario = u.id_usuario
INNER JOIN tbl_salones s ON r.id_salon = s.id_salon
INNER JOIN tbl_edificios e ON s.id_edificio = e.id_edificio
WHERE r.estatus != 'Eliminado';

DELIMITER $$
CREATE PROCEDURE IF NOT EXISTS sp_insertar_reservacion(IN p_id_usuario INT, IN p_id_salon INT, IN p_fecha_hora DATETIME, IN p_estatus VARCHAR(20))
BEGIN
    INSERT INTO tbl_reservaciones (id_usuario, id_salon, fecha_hora, estatus) VALUES (p_id_usuario, p_id_salon, p_fecha_hora, p_estatus);
END$$

CREATE PROCEDURE IF NOT EXISTS sp_actualizar_reservacion(IN p_id_reserva INT, IN p_id_usuario INT, IN p_id_salon INT, IN p_fecha_hora DATETIME, IN p_estatus VARCHAR(20))
BEGIN
    UPDATE tbl_reservaciones SET id_usuario = p_id_usuario, id_salon = p_id_salon, fecha_hora = p_fecha_hora, estatus = p_estatus WHERE id_reserva = p_id_reserva;
END$$

CREATE PROCEDURE IF NOT EXISTS sp_eliminar_reservacion(IN p_id_reserva INT)
BEGIN
    UPDATE tbl_reservaciones SET estatus = 'Eliminado' WHERE id_reserva = p_id_reserva;
END$$
DELIMITER ;