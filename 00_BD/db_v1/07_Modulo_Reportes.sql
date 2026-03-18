USE db_gam;
-- ========================================================================
-- VISTA: Muestra el ultimo estado de cada mueble sin duplicados
-- ========================================================================
CREATE OR REPLACE VIEW view_reportes_recientes AS
SELECT 
    R.id_reporte,
    U.matricula,
    I.id_mobiliario AS codigo_mueble,
    I.id_tipo_mobi AS tipo_material,
    S.nombre AS nombre_salon,
    R.id_tipo_reporte AS tipo_dano,
    R.descripcion,
    R.id_prioridad AS prioridad,
    R.fecha_reporte,
    R.id_estatus_reporte AS estatus
FROM tbl_reportes_mobiliario R
INNER JOIN tbl_usuarios U ON R.id_usuario = U.id_usuario
INNER JOIN tbl_inventario I ON R.id_inventario = I.id_inventario
INNER JOIN tbl_salones S ON I.id_salon = S.id_salon
WHERE R.id_reporte IN (
    SELECT MAX(id_reporte) 
    FROM tbl_reportes_mobiliario 
    GROUP BY id_inventario
)
ORDER BY R.fecha_reporte DESC;

-- ========================================================================
-- PROCEDIMIENTO: Siempre hace INSERT para mantener historial
-- ========================================================================

DELIMITER $$
CREATE PROCEDURE sp_insertar_reporte_mobiliario(
    IN p_id_usuario INT,
    IN p_id_inventario INT,
    IN p_id_tipo_reporte VARCHAR(100),
    IN p_descripcion TEXT,
    IN p_id_prioridad VARCHAR(20),
    IN p_id_estatus_reporte VARCHAR(50)
)
BEGIN
    INSERT INTO tbl_reportes_mobiliario (
        id_usuario, id_inventario, id_tipo_reporte, 
        descripcion, id_prioridad, id_estatus_reporte
    ) VALUES (
        p_id_usuario, p_id_inventario, p_id_tipo_reporte, 
        p_descripcion, p_id_prioridad, p_id_estatus_reporte
    );
END$$
DELIMITER ;