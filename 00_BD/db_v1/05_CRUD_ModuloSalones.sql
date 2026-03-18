-- ===============================================================
-- VIEW para listado de salones
-- ===============================================================
CREATE OR REPLACE VIEW view_salones_tabla AS
SELECT 
    s.id_salon,
    s.id_edificio,
    s.nombre,
    s.id_tipo_salon AS tipo,
    s.capacidad_personas AS capacidad,
    e.nombre AS edificio,
    s.id_estatus AS estatus
FROM 
    tbl_salones s
    INNER JOIN tbl_edificios e ON s.id_edificio = e.id_edificio
ORDER BY 
    s.id_salon;
    
-- ===============================================================
-- SP para insertar salones
-- ===============================================================
    
    DELIMITER $$

CREATE PROCEDURE sp_insertar_salon(
    IN p_id_edificio INT,
    IN p_tipo_salon VARCHAR(20),
    IN p_nombre VARCHAR(50),
    IN p_capacidad_personas INT,
    IN p_estatus VARCHAR(20)
)
BEGIN
    DECLARE v_id_salon INT;
    DECLARE v_edificio_existe INT;
    DECLARE v_nombre_existe INT;
    
    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Error al insertar el salón' AS mensaje, 0 AS id_salon;
    END;
    
    START TRANSACTION;
    
    
    SELECT COUNT(*) INTO v_edificio_existe 
    FROM tbl_edificios 
    WHERE id_edificio = p_id_edificio AND id_estatus = 'Activo';
    
    IF v_edificio_existe = 0 THEN
        SELECT 'Error: El edificio no existe o no está activo' AS mensaje, 0 AS id_salon;
        ROLLBACK;
    ELSE
        
        SELECT COUNT(*) INTO v_nombre_existe 
        FROM tbl_salones 
        WHERE nombre = p_nombre;
        
        IF v_nombre_existe > 0 THEN
            SELECT 'Error: Ya existe un salón con ese nombre' AS mensaje, 0 AS id_salon;
            ROLLBACK;
        ELSE
           
            INSERT INTO tbl_salones (
                id_edificio,
                id_tipo_salon,
                nombre,
                capacidad_personas,
                id_estatus
            ) VALUES (
                p_id_edificio,
                p_tipo_salon,
                p_nombre,
                p_capacidad_personas,
                p_estatus
            );
            
            
            SET v_id_salon = LAST_INSERT_ID();
            
           
            UPDATE tbl_edificios 
            SET total_salones = total_salones + 1 
            WHERE id_edificio = p_id_edificio;
            
            COMMIT;
            
           
            SELECT 'Salón agregado correctamente' AS mensaje, v_id_salon AS id_salon;
        END IF;
    END IF;
END$$

DELIMITER ;

-- ===============================================================
-- SP para actualizar salones
-- ===============================================================

DELIMITER $$

CREATE PROCEDURE sp_actualizar_salon(
    IN p_id_salon INT,
    IN p_id_edificio INT,
    IN p_tipo_salon VARCHAR(20),
    IN p_nombre VARCHAR(50),
    IN p_capacidad_personas INT,
    IN p_estatus VARCHAR(20)
)
BEGIN
    DECLARE v_edificio_existe INT;
    DECLARE v_nombre_existe INT;
    DECLARE v_salon_existe INT;
    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Error al actualizar el salón' AS mensaje, 0 AS id_salon;
    END;
    
    START TRANSACTION;
    
    -- Validar que el salón a actualizar exista
    SELECT COUNT(*) INTO v_salon_existe 
    FROM tbl_salones 
    WHERE id_salon = p_id_salon;
    
    IF v_salon_existe = 0 THEN
        SELECT 'Error: El salón no existe' AS mensaje, 0 AS id_salon;
        ROLLBACK;
    ELSE
        -- Validar que el edificio exista y esté activo
        SELECT COUNT(*) INTO v_edificio_existe 
        FROM tbl_edificios 
        WHERE id_edificio = p_id_edificio AND id_estatus = 'Activo';
        
        IF v_edificio_existe = 0 THEN
            SELECT 'Error: El edificio no existe o no está activo' AS mensaje, 0 AS id_salon;
            ROLLBACK;
        ELSE
            -- Validar que el nombre no esté duplicado (excepto el mismo salón)
            SELECT COUNT(*) INTO v_nombre_existe 
            FROM tbl_salones 
            WHERE nombre = p_nombre AND id_salon != p_id_salon;
            
            IF v_nombre_existe > 0 THEN
                SELECT 'Error: Ya existe otro salón con ese nombre' AS mensaje, 0 AS id_salon;
                ROLLBACK;
            ELSE
                -- Actualizar el salón
                UPDATE tbl_salones 
                SET 
                    id_edificio = p_id_edificio,
                    id_tipo_salon = p_tipo_salon,
                    nombre = p_nombre,
                    capacidad_personas = p_capacidad_personas,
                    id_estatus = p_estatus
                WHERE id_salon = p_id_salon;
                
                COMMIT;
                
                SELECT 'Salón actualizado correctamente' AS mensaje, p_id_salon AS id_salon;
            END IF;
        END IF;
    END IF;
END$$

DELIMITER ;

-- ===============================================================
-- SP para eliminar lógicamente un salón
-- ===============================================================

DELIMITER $$

CREATE PROCEDURE sp_eliminar_salon(
    IN p_id_salon INT
)
BEGIN
    DECLARE v_salon_existe INT;
    DECLARE v_estatus_actual VARCHAR(20);
    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Error al eliminar el salón' AS mensaje;
    END;
    
    START TRANSACTION;
    
    -- Validar que el salón exista
    SELECT COUNT(*), id_estatus INTO v_salon_existe, v_estatus_actual
    FROM tbl_salones 
    WHERE id_salon = p_id_salon
    GROUP BY id_estatus;
    
    IF v_salon_existe = 0 THEN
        SELECT 'Error: El salón no existe' AS mensaje;
        ROLLBACK;
    ELSE
        -- Verificar si ya está eliminado
        IF v_estatus_actual = 'Eliminado' THEN
            SELECT 'El salón ya se encuentra eliminado' AS mensaje;
            ROLLBACK;
        ELSE
            -- Cambiar el estatus a Eliminado
            UPDATE tbl_salones 
            SET id_estatus = 'Eliminado'
            WHERE id_salon = p_id_salon;
            
            COMMIT;
            
            SELECT 'Salón eliminado correctamente' AS mensaje;
        END IF;
    END IF;
END$$

DELIMITER ;

-- ===============================================================
-- VIEW para detalles completos de un salón (con mobiliario del inventario)
-- ===============================================================
CREATE OR REPLACE VIEW `db_gam`.`view_detalle_salon_completo` AS
SELECT 
    -- Información básica del salón
    s.id_salon,
    s.nombre AS nombre_salon,
    CASE 
        WHEN s.id_tipo_salon = 'Salon' THEN 'Salón'
        ELSE s.id_tipo_salon
    END AS tipo_salon,
    s.capacidad_personas AS capacidad,
    s.id_estatus AS estatus_salon,
    
    -- Información del edificio
    e.id_edificio,
    e.nombre AS nombre_edificio,
    e.ubicacion AS ubicacion_edificio,
    e.pisos AS pisos_edificio,
    
    -- División académica
    da.division_academica,
    
    -- Mobiliario (agrupado por tipo)
    i.id_tipo_mobi AS tipo_mobiliario,
    COUNT(*) AS total_mobiliario,
    SUM(CASE WHEN i.id_estatus_actual = 'Disponible' THEN 1 ELSE 0 END) AS disponibles,
    SUM(CASE WHEN i.id_estatus_actual = 'En uso' THEN 1 ELSE 0 END) AS en_uso

FROM tbl_salones s
INNER JOIN tbl_edificios e ON s.id_edificio = e.id_edificio
INNER JOIN tbl_div_academica da ON e.id_div_academica = da.id_div_academica
INNER JOIN tbl_inventario i ON i.id_salon = s.id_salon
GROUP BY s.id_salon, i.id_tipo_mobi;