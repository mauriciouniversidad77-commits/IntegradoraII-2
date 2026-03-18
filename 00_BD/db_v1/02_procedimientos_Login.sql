-- ===============================================================
-- Usar la Base de datos --
-- ===============================================================
USE db_gam;

-- ===============================================================
-- Procedimiento almacenado para login de Usuarios
-- ===============================================================
DELIMITER $$

CREATE PROCEDURE sp_login_usuario(
    IN p_matricula VARCHAR(50),
    IN p_password VARCHAR(255)
)
BEGIN
    DECLARE v_password_hash VARCHAR(64);
    DECLARE v_id_usuario INT;

    -- Buscar usuario activo
    SELECT id_usuario, password_hash
    INTO v_id_usuario, v_password_hash
    FROM tbl_usuarios
    WHERE matricula = p_matricula
      AND id_estatus = 'Activo'
    LIMIT 1;

    -- Si no existe usuario activo
    IF v_id_usuario IS NULL THEN
        SELECT 
            0 AS success,
            'Usuario no encontrado o inactivo' AS message;
    ELSE
        -- Comparar hash
        IF v_password_hash = SHA2(p_password, 256) THEN

            SELECT 
                1 AS success,
                'Login correcto' AS message,
                u.id_usuario,
                u.matricula,
                u.id_rol,
                u.id_turno,
                p.nombre,
                p.apellido_paterno,
                p.apellido_materno
            FROM tbl_usuarios u
            INNER JOIN tbl_personas p 
                ON p.id_persona = u.id_persona
            WHERE u.id_usuario = v_id_usuario;

        ELSE
            SELECT 
                0 AS success,
                'Contraseña incorrecta' AS message;
        END IF;
    END IF;

END $$

DELIMITER ;
