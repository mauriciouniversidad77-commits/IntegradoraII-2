-- ===============================================================
-- Modulo Inventario General --
-- ===============================================================
-- ===============================================================
-- Usar la Base de datos --
-- ===============================================================
USE db_gam;

-- ===============================================================
-- Vista tabla Inventario General --
-- ===============================================================
CREATE OR REPLACE VIEW view_inventario_general AS
SELECT 
    id_tipo_mobi AS material, 
    id_categoria_mobi AS categoria,
    COUNT(*) AS total,
    SUM(CASE WHEN id_estatus_actual = 'Disponible' THEN 1 ELSE 0 END) AS disponibles,
    SUM(CASE WHEN id_estatus_actual = 'En uso' THEN 1 ELSE 0 END) AS uso,
    -- Porcentajes
    ROUND(SUM(CASE WHEN id_estatus_actual = 'Disponible' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS pct_disponibles
FROM tbl_inventario
WHERE id_estatus = 'Activo'
GROUP BY id_tipo_mobi, id_categoria_mobi;

-- ===============================================================
-- Vista tabla Inventario Detalle --
-- ===============================================================

DELIMITER $$

CREATE PROCEDURE sp_getDetalleInventarioPorTipo(
    IN p_tipo_mobi VARCHAR(50) 
)
BEGIN
    SELECT
        i.id_inventario,
        i.id_mobiliario,
        i.id_tipo_mobi,
        i.id_categoria_mobi,
        i.observaciones,
        i.id_estatus_actual,
        s.nombre AS nombre_salon,
        s.capacidad_personas,
        e.nombre AS nombre_edificio,
        e.ubicacion
    FROM tbl_inventario AS i 
    INNER JOIN tbl_salones AS s ON i.id_salon = s.id_salon
    RIGHT JOIN tbl_edificios AS e ON s.id_edificio = e.id_edificio
    WHERE i.id_estatus = 'Activo'
    AND i.id_tipo_mobi = p_tipo_mobi; 
END $$

DELIMITER ;

-- ===============================================================
-- Nuevo Material con validación de existencia --
-- ===============================================================
DELIMITER $$

CREATE PROCEDURE sp_registrar_inventario(
    IN p_id_salon INT,
    IN p_id_mobiliario VARCHAR(10),
    IN p_id_edificio INT,
    IN p_id_ubicacion ENUM('Edificio','Administracion'),
    IN p_id_tipo_mobi ENUM('Silla','Mesa','Pizarron','Ventana','Cañon','Pantalla','Extension','HDMI','Proyector'),
    IN p_id_categoria_mobi ENUM('Tecnología','Cables','Eléctrico','Papelería'),
    IN p_id_estatus ENUM('Activo','Inactivo','Eliminado'),
    IN p_id_estatus_actual ENUM('Disponible','En uso'),
    IN p_observaciones TEXT
)
BEGIN
    -- Variables para validación
    DECLARE v_existe_relacion INT;
    DECLARE v_existe_mobiliario INT;

    -- 1. Validar si el ID de mobiliario ya existe
    SELECT COUNT(*) INTO v_existe_mobiliario 
    FROM tbl_inventario 
    WHERE id_mobiliario = p_id_mobiliario;

    IF v_existe_mobiliario > 0 THEN
        -- Error si el mobiliario ya está registrado
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Error: El ID de mobiliario ya existe en el sistema.';
    ELSE
        -- 2. Validar que el salón pertenezca al edificio (Integridad lógica)
        SELECT COUNT(*) INTO v_existe_relacion 
        FROM tbl_salones 
        WHERE id_salon = p_id_salon AND id_edificio = p_id_edificio;

         IF v_existe_relacion > 0 THEN
            -- Insertar el nuevo registro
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
            ) 
            VALUES (
                p_id_salon, 
                p_id_mobiliario, 
                p_id_edificio, 
                p_id_ubicacion, 
                p_id_tipo_mobi, 
                p_id_categoria_mobi, 
                p_id_estatus, 
                p_id_estatus_actual, 
                p_observaciones
            );
            
            SELECT 'Registro insertado con éxito' AS mensaje;
        ELSE
            -- Error si el salón no coincide con el edificio
            SIGNAL SQLSTATE '45000' 
            SET MESSAGE_TEXT = 'Error: El salón no pertenece al edificio seleccionado.';
         END IF;
    END IF;

END $$

DELIMITER ;

-- ===============================================================
-- Nuevo Material con validación de existencia --
-- ===============================================================
DELIMITER $$

CREATE PROCEDURE sp_actualizar_Inventario(
    IN p_id_inventario INT,
    IN p_estatus_actual VARCHAR(20)
)
BEGIN
    UPDATE tbl_inventario 
    SET id_estatus_actual = p_estatus_actual
    WHERE id_inventario = p_id_inventario;
END $$

DELIMITER ;

-- ===============================================================
-- Nuevo Material con validación de existencia --
-- ===============================================================
DELIMITER $$
CREATE PROCEDURE sp_getEdificiosActivos()
BEGIN
    SELECT id_edificio, nombre 
    FROM tbl_edificios 
    WHERE id_estatus = 'Activo'
    ORDER BY nombre ASC;
END $$
DELIMITER ;

-- ===============================================================
-- Nuevo Material con validación de existencia --
-- ===============================================================
DELIMITER $$
CREATE PROCEDURE sp_getSalonesPorEdificio(IN p_id_edificio INT)
BEGIN
    SELECT id_salon, nombre, id_tipo_salon 
    FROM tbl_salones 
    WHERE id_edificio = p_id_edificio 
      AND id_estatus = 'Activo'
    ORDER BY nombre ASC;
END $$
DELIMITER ;

-- ===============================================================
-- Eliminar --
-- ===============================================================
DELIMITER $$

CREATE PROCEDURE sp_eliminar_Inventario(
    IN p_id_inventario INT
)
BEGIN
    UPDATE tbl_inventario 
    SET id_estatus = 'Eliminado'
    WHERE id_inventario = p_id_inventario;
END $$

DELIMITER ;