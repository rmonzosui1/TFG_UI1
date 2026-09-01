CREATE OR REPLACE PACKAGE ADMIN_REMOTA_PKG AS

    PROCEDURE CREAR_ROL (
        P_DBLINK    IN  VARCHAR2,
        P_ROL       IN  VARCHAR2,
        P_RESULTADO OUT VARCHAR2,
        P_MENSAJE   OUT VARCHAR2,
        P_SQL       OUT VARCHAR2
    );

    PROCEDURE ELIMINAR_ROL (
        P_DBLINK    IN  VARCHAR2,
        P_ROL       IN  VARCHAR2,
        P_RESULTADO OUT VARCHAR2,
        P_MENSAJE   OUT VARCHAR2,
        P_SQL       OUT VARCHAR2
    );

    PROCEDURE CREAR_USUARIO (
        P_DBLINK    IN  VARCHAR2,
        P_USUARIO   IN  VARCHAR2,
        P_PASSWORD  IN  VARCHAR2,
        P_RESULTADO OUT VARCHAR2,
        P_MENSAJE   OUT VARCHAR2,
        P_SQL       OUT VARCHAR2
    );

    PROCEDURE ELIMINAR_USUARIO (
        P_DBLINK    IN  VARCHAR2,
        P_USUARIO   IN  VARCHAR2,
        P_RESULTADO OUT VARCHAR2,
        P_MENSAJE   OUT VARCHAR2,
        P_SQL       OUT VARCHAR2
    );

    PROCEDURE BLOQUEAR_USUARIO (
        P_DBLINK    IN  VARCHAR2,
        P_USUARIO   IN  VARCHAR2,
        P_RESULTADO OUT VARCHAR2,
        P_MENSAJE   OUT VARCHAR2,
        P_SQL       OUT VARCHAR2
    );

    PROCEDURE DESBLOQUEAR_USUARIO (
        P_DBLINK    IN  VARCHAR2,
        P_USUARIO   IN  VARCHAR2,
        P_RESULTADO OUT VARCHAR2,
        P_MENSAJE   OUT VARCHAR2,
        P_SQL       OUT VARCHAR2
    );

    PROCEDURE ASIGNAR_ROL_USUARIO (
        P_DBLINK    IN  VARCHAR2,
        P_ROL       IN  VARCHAR2,
        P_USUARIO   IN  VARCHAR2,
        P_RESULTADO OUT VARCHAR2,
        P_MENSAJE   OUT VARCHAR2,
        P_SQL       OUT VARCHAR2
    );

    PROCEDURE REVOCAR_ROL_USUARIO (
        P_DBLINK    IN  VARCHAR2,
        P_ROL       IN  VARCHAR2,
        P_USUARIO   IN  VARCHAR2,
        P_RESULTADO OUT VARCHAR2,
        P_MENSAJE   OUT VARCHAR2,
        P_SQL       OUT VARCHAR2
    );

    PROCEDURE ASIGNAR_ROL_ROL (
        P_DBLINK      IN  VARCHAR2,
        P_ROL_ORIGEN  IN  VARCHAR2,
        P_ROL_DESTINO IN  VARCHAR2,
        P_RESULTADO   OUT VARCHAR2,
        P_MENSAJE     OUT VARCHAR2,
        P_SQL         OUT VARCHAR2
    );

    PROCEDURE REVOCAR_ROL_ROL (
        P_DBLINK      IN  VARCHAR2,
        P_ROL_ORIGEN  IN  VARCHAR2,
        P_ROL_DESTINO IN  VARCHAR2,
        P_RESULTADO   OUT VARCHAR2,
        P_MENSAJE     OUT VARCHAR2,
        P_SQL         OUT VARCHAR2
    );

    PROCEDURE CONCEDER_PRIVILEGIO_OBJETO (
        P_DBLINK      IN  VARCHAR2,
        P_PRIVILEGIO  IN  VARCHAR2,
        P_OWNER       IN  VARCHAR2,
        P_OBJETO      IN  VARCHAR2,
        P_BENEFICIARIO IN VARCHAR2,
        P_RESULTADO   OUT VARCHAR2,
        P_MENSAJE     OUT VARCHAR2,
        P_SQL         OUT VARCHAR2
    );

    PROCEDURE REVOCAR_PRIVILEGIO_OBJETO (
        P_DBLINK      IN  VARCHAR2,
        P_PRIVILEGIO  IN  VARCHAR2,
        P_OWNER       IN  VARCHAR2,
        P_OBJETO      IN  VARCHAR2,
        P_BENEFICIARIO IN VARCHAR2,
        P_RESULTADO   OUT VARCHAR2,
        P_MENSAJE     OUT VARCHAR2,
        P_SQL         OUT VARCHAR2
    );

END ADMIN_REMOTA_PKG;
/

CREATE OR REPLACE PACKAGE BODY ADMIN_REMOTA_PKG AS


    ------------------------------------------------------------------
    -- VALIDAR DBLINK
    ------------------------------------------------------------------

    FUNCTION VALIDAR_DBLINK (
        P_DBLINK IN VARCHAR2
    ) RETURN VARCHAR2
    IS
    BEGIN

        IF P_DBLINK IS NULL THEN
            RAISE_APPLICATION_ERROR(
                -20100,
                'El DBLINK no puede ser NULL'
            );
        END IF;

        RETURN DBMS_ASSERT.SIMPLE_SQL_NAME(
            UPPER(TRIM(P_DBLINK))
        );

    END VALIDAR_DBLINK;



    ------------------------------------------------------------------
    -- 1. CREAR ROL
    ------------------------------------------------------------------

    PROCEDURE CREAR_ROL (
        P_DBLINK    IN  VARCHAR2,
        P_ROL       IN  VARCHAR2,
        P_RESULTADO OUT VARCHAR2,
        P_MENSAJE   OUT VARCHAR2,
        P_SQL       OUT VARCHAR2
    )
    IS
        L_BLOQUE VARCHAR2(4000);
        L_DBLINK VARCHAR2(128);
    BEGIN

        L_DBLINK := VALIDAR_DBLINK(P_DBLINK);

        P_SQL :=
            'CREATE ROLE "' ||
            UPPER(TRIM(P_ROL)) ||
            '"';

        L_BLOQUE :=
            'BEGIN ' ||
            'ADMIN_ROLES.ADMINISTRACION_ORACLE_PKG.CREAR_ROL@' ||
            L_DBLINK ||
            '(:1); END;';

        EXECUTE IMMEDIATE L_BLOQUE
            USING IN P_ROL;

        P_RESULTADO := 'OK';
        P_MENSAJE   := 'Rol creado correctamente.';

    EXCEPTION
        WHEN OTHERS THEN
            P_RESULTADO := 'ERROR';
            P_MENSAJE   := SQLERRM;
    END CREAR_ROL;



    ------------------------------------------------------------------
    -- 2. ELIMINAR ROL
    ------------------------------------------------------------------

    PROCEDURE ELIMINAR_ROL (
        P_DBLINK    IN  VARCHAR2,
        P_ROL       IN  VARCHAR2,
        P_RESULTADO OUT VARCHAR2,
        P_MENSAJE   OUT VARCHAR2,
        P_SQL       OUT VARCHAR2
    )
    IS
        L_BLOQUE VARCHAR2(4000);
        L_DBLINK VARCHAR2(128);
    BEGIN

        L_DBLINK := VALIDAR_DBLINK(P_DBLINK);

        P_SQL :=
            'DROP ROLE "' ||
            UPPER(TRIM(P_ROL)) ||
            '"';

        L_BLOQUE :=
            'BEGIN ' ||
            'ADMIN_ROLES.ADMINISTRACION_ORACLE_PKG.ELIMINAR_ROL@' ||
            L_DBLINK ||
            '(:1); END;';

        EXECUTE IMMEDIATE L_BLOQUE
            USING IN P_ROL;

        P_RESULTADO := 'OK';
        P_MENSAJE   := 'Rol eliminado correctamente.';

    EXCEPTION
        WHEN OTHERS THEN
            P_RESULTADO := 'ERROR';
            P_MENSAJE   := SQLERRM;
    END ELIMINAR_ROL;



    ------------------------------------------------------------------
    -- 3. CREAR USUARIO
    ------------------------------------------------------------------

    PROCEDURE CREAR_USUARIO (
        P_DBLINK    IN  VARCHAR2,
        P_USUARIO   IN  VARCHAR2,
        P_PASSWORD  IN  VARCHAR2,
        P_RESULTADO OUT VARCHAR2,
        P_MENSAJE   OUT VARCHAR2,
        P_SQL       OUT VARCHAR2
    )
    IS
        L_BLOQUE VARCHAR2(4000);
        L_DBLINK VARCHAR2(128);
    BEGIN

        L_DBLINK := VALIDAR_DBLINK(P_DBLINK);

        -- Nunca devolvemos ni auditamos la contraseña real.
        P_SQL :=
            'CREATE USER "' ||
            UPPER(TRIM(P_USUARIO)) ||
            '" IDENTIFIED BY ********';

        L_BLOQUE :=
            'BEGIN ' ||
            'ADMIN_ROLES.ADMINISTRACION_ORACLE_PKG.CREAR_USUARIO@' ||
            L_DBLINK ||
            '(:1,:2); END;';

        EXECUTE IMMEDIATE L_BLOQUE
            USING IN P_USUARIO,
                  IN P_PASSWORD;

        P_RESULTADO := 'OK';
        P_MENSAJE   := 'Usuario creado correctamente.';

    EXCEPTION
        WHEN OTHERS THEN
            P_RESULTADO := 'ERROR';
            P_MENSAJE   := SQLERRM;
    END CREAR_USUARIO;



    ------------------------------------------------------------------
    -- 4. ELIMINAR USUARIO
    ------------------------------------------------------------------

    PROCEDURE ELIMINAR_USUARIO (
        P_DBLINK    IN  VARCHAR2,
        P_USUARIO   IN  VARCHAR2,
        P_RESULTADO OUT VARCHAR2,
        P_MENSAJE   OUT VARCHAR2,
        P_SQL       OUT VARCHAR2
    )
    IS
        L_BLOQUE VARCHAR2(4000);
        L_DBLINK VARCHAR2(128);
    BEGIN

        L_DBLINK := VALIDAR_DBLINK(P_DBLINK);

        P_SQL :=
            'DROP USER "' ||
            UPPER(TRIM(P_USUARIO)) ||
            '"';

        L_BLOQUE :=
            'BEGIN ' ||
            'ADMIN_ROLES.ADMINISTRACION_ORACLE_PKG.ELIMINAR_USUARIO@' ||
            L_DBLINK ||
            '(:1); END;';

        EXECUTE IMMEDIATE L_BLOQUE
            USING IN P_USUARIO;

        P_RESULTADO := 'OK';
        P_MENSAJE   := 'Usuario eliminado correctamente.';

    EXCEPTION
        WHEN OTHERS THEN
            P_RESULTADO := 'ERROR';
            P_MENSAJE   := SQLERRM;
    END ELIMINAR_USUARIO;



    ------------------------------------------------------------------
    -- 5. BLOQUEAR USUARIO
    ------------------------------------------------------------------

    PROCEDURE BLOQUEAR_USUARIO (
        P_DBLINK    IN  VARCHAR2,
        P_USUARIO   IN  VARCHAR2,
        P_RESULTADO OUT VARCHAR2,
        P_MENSAJE   OUT VARCHAR2,
        P_SQL       OUT VARCHAR2
    )
    IS
        L_BLOQUE VARCHAR2(4000);
        L_DBLINK VARCHAR2(128);
    BEGIN

        L_DBLINK := VALIDAR_DBLINK(P_DBLINK);

        P_SQL :=
            'ALTER USER "' ||
            UPPER(TRIM(P_USUARIO)) ||
            '" ACCOUNT LOCK';

        L_BLOQUE :=
            'BEGIN ' ||
            'ADMIN_ROLES.ADMINISTRACION_ORACLE_PKG.BLOQUEAR_USUARIO@' ||
            L_DBLINK ||
            '(:1); END;';

        EXECUTE IMMEDIATE L_BLOQUE
            USING IN P_USUARIO;

        P_RESULTADO := 'OK';
        P_MENSAJE   := 'Usuario bloqueado correctamente.';

    EXCEPTION
        WHEN OTHERS THEN
            P_RESULTADO := 'ERROR';
            P_MENSAJE   := SQLERRM;
    END BLOQUEAR_USUARIO;



    ------------------------------------------------------------------
    -- 6. DESBLOQUEAR USUARIO
    ------------------------------------------------------------------

    PROCEDURE DESBLOQUEAR_USUARIO (
        P_DBLINK    IN  VARCHAR2,
        P_USUARIO   IN  VARCHAR2,
        P_RESULTADO OUT VARCHAR2,
        P_MENSAJE   OUT VARCHAR2,
        P_SQL       OUT VARCHAR2
    )
    IS
        L_BLOQUE VARCHAR2(4000);
        L_DBLINK VARCHAR2(128);
    BEGIN

        L_DBLINK := VALIDAR_DBLINK(P_DBLINK);

        P_SQL :=
            'ALTER USER "' ||
            UPPER(TRIM(P_USUARIO)) ||
            '" ACCOUNT UNLOCK';

        L_BLOQUE :=
            'BEGIN ' ||
            'ADMIN_ROLES.ADMINISTRACION_ORACLE_PKG.DESBLOQUEAR_USUARIO@' ||
            L_DBLINK ||
            '(:1); END;';

        EXECUTE IMMEDIATE L_BLOQUE
            USING IN P_USUARIO;

        P_RESULTADO := 'OK';
        P_MENSAJE   := 'Usuario desbloqueado correctamente.';

    EXCEPTION
        WHEN OTHERS THEN
            P_RESULTADO := 'ERROR';
            P_MENSAJE   := SQLERRM;
    END DESBLOQUEAR_USUARIO;



    ------------------------------------------------------------------
    -- 7. ASIGNAR ROL A USUARIO
    ------------------------------------------------------------------

    PROCEDURE ASIGNAR_ROL_USUARIO (
        P_DBLINK    IN  VARCHAR2,
        P_ROL       IN  VARCHAR2,
        P_USUARIO   IN  VARCHAR2,
        P_RESULTADO OUT VARCHAR2,
        P_MENSAJE   OUT VARCHAR2,
        P_SQL       OUT VARCHAR2
    )
    IS
        L_BLOQUE VARCHAR2(4000);
        L_DBLINK VARCHAR2(128);
    BEGIN

        L_DBLINK := VALIDAR_DBLINK(P_DBLINK);

        P_SQL :=
            'GRANT "' ||
            UPPER(TRIM(P_ROL)) ||
            '" TO "' ||
            UPPER(TRIM(P_USUARIO)) ||
            '"';

        L_BLOQUE :=
            'BEGIN ' ||
            'ADMIN_ROLES.ADMINISTRACION_ORACLE_PKG.ASIGNAR_ROL_USUARIO@' ||
            L_DBLINK ||
            '(:1,:2); END;';

        EXECUTE IMMEDIATE L_BLOQUE
            USING IN P_ROL,
                  IN P_USUARIO;

        P_RESULTADO := 'OK';
        P_MENSAJE   := 'Rol asignado correctamente al usuario.';

    EXCEPTION
        WHEN OTHERS THEN
            P_RESULTADO := 'ERROR';
            P_MENSAJE   := SQLERRM;
    END ASIGNAR_ROL_USUARIO;



    ------------------------------------------------------------------
    -- 8. REVOCAR ROL DE USUARIO
    ------------------------------------------------------------------

    PROCEDURE REVOCAR_ROL_USUARIO (
        P_DBLINK    IN  VARCHAR2,
        P_ROL       IN  VARCHAR2,
        P_USUARIO   IN  VARCHAR2,
        P_RESULTADO OUT VARCHAR2,
        P_MENSAJE   OUT VARCHAR2,
        P_SQL       OUT VARCHAR2
    )
    IS
        L_BLOQUE VARCHAR2(4000);
        L_DBLINK VARCHAR2(128);
    BEGIN

        L_DBLINK := VALIDAR_DBLINK(P_DBLINK);

        P_SQL :=
            'REVOKE "' ||
            UPPER(TRIM(P_ROL)) ||
            '" FROM "' ||
            UPPER(TRIM(P_USUARIO)) ||
            '"';

        L_BLOQUE :=
            'BEGIN ' ||
            'ADMIN_ROLES.ADMINISTRACION_ORACLE_PKG.REVOCAR_ROL_USUARIO@' ||
            L_DBLINK ||
            '(:1,:2); END;';

        EXECUTE IMMEDIATE L_BLOQUE
            USING IN P_ROL,
                  IN P_USUARIO;

        P_RESULTADO := 'OK';
        P_MENSAJE   := 'Rol revocado correctamente al usuario.';

    EXCEPTION
        WHEN OTHERS THEN
            P_RESULTADO := 'ERROR';
            P_MENSAJE   := SQLERRM;
    END REVOCAR_ROL_USUARIO;



    ------------------------------------------------------------------
    -- 9. ASIGNAR ROL A ROL
    ------------------------------------------------------------------

    PROCEDURE ASIGNAR_ROL_ROL (
        P_DBLINK      IN  VARCHAR2,
        P_ROL_ORIGEN  IN  VARCHAR2,
        P_ROL_DESTINO IN  VARCHAR2,
        P_RESULTADO   OUT VARCHAR2,
        P_MENSAJE     OUT VARCHAR2,
        P_SQL         OUT VARCHAR2
    )
    IS
        L_BLOQUE VARCHAR2(4000);
        L_DBLINK VARCHAR2(128);
    BEGIN

        L_DBLINK := VALIDAR_DBLINK(P_DBLINK);

        P_SQL :=
            'GRANT "' ||
            UPPER(TRIM(P_ROL_ORIGEN)) ||
            '" TO "' ||
            UPPER(TRIM(P_ROL_DESTINO)) ||
            '"';

        L_BLOQUE :=
            'BEGIN ' ||
            'ADMIN_ROLES.ADMINISTRACION_ORACLE_PKG.ASIGNAR_ROL_ROL@' ||
            L_DBLINK ||
            '(:1,:2); END;';

        EXECUTE IMMEDIATE L_BLOQUE
            USING IN P_ROL_ORIGEN,
                  IN P_ROL_DESTINO;

        P_RESULTADO := 'OK';
        P_MENSAJE   := 'Rol asignado correctamente al rol.';

    EXCEPTION
        WHEN OTHERS THEN
            P_RESULTADO := 'ERROR';
            P_MENSAJE   := SQLERRM;
    END ASIGNAR_ROL_ROL;



    ------------------------------------------------------------------
    -- 10. REVOCAR ROL DE ROL
    ------------------------------------------------------------------

    PROCEDURE REVOCAR_ROL_ROL (
        P_DBLINK      IN  VARCHAR2,
        P_ROL_ORIGEN  IN  VARCHAR2,
        P_ROL_DESTINO IN  VARCHAR2,
        P_RESULTADO   OUT VARCHAR2,
        P_MENSAJE     OUT VARCHAR2,
        P_SQL         OUT VARCHAR2
    )
    IS
        L_BLOQUE VARCHAR2(4000);
        L_DBLINK VARCHAR2(128);
    BEGIN

        L_DBLINK := VALIDAR_DBLINK(P_DBLINK);

        P_SQL :=
            'REVOKE "' ||
            UPPER(TRIM(P_ROL_ORIGEN)) ||
            '" FROM "' ||
            UPPER(TRIM(P_ROL_DESTINO)) ||
            '"';

        L_BLOQUE :=
            'BEGIN ' ||
            'ADMIN_ROLES.ADMINISTRACION_ORACLE_PKG.REVOCAR_ROL_ROL@' ||
            L_DBLINK ||
            '(:1,:2); END;';

        EXECUTE IMMEDIATE L_BLOQUE
            USING IN P_ROL_ORIGEN,
                  IN P_ROL_DESTINO;

        P_RESULTADO := 'OK';
        P_MENSAJE   := 'Rol revocado correctamente del rol.';

    EXCEPTION
        WHEN OTHERS THEN
            P_RESULTADO := 'ERROR';
            P_MENSAJE   := SQLERRM;
    END REVOCAR_ROL_ROL;



    ------------------------------------------------------------------
    -- 11. CONCEDER PRIVILEGIO
    ------------------------------------------------------------------

    PROCEDURE CONCEDER_PRIVILEGIO_OBJETO (
        P_DBLINK       IN  VARCHAR2,
        P_PRIVILEGIO   IN  VARCHAR2,
        P_OWNER        IN  VARCHAR2,
        P_OBJETO       IN  VARCHAR2,
        P_BENEFICIARIO IN  VARCHAR2,
        P_RESULTADO    OUT VARCHAR2,
        P_MENSAJE      OUT VARCHAR2,
        P_SQL          OUT VARCHAR2
    )
    IS
        L_BLOQUE VARCHAR2(4000);
        L_DBLINK VARCHAR2(128);
    BEGIN

        L_DBLINK := VALIDAR_DBLINK(P_DBLINK);

        P_SQL :=
            'GRANT ' || UPPER(TRIM(P_PRIVILEGIO)) ||
            ' ON "' || UPPER(TRIM(P_OWNER)) ||
            '"."' || UPPER(TRIM(P_OBJETO)) ||
            '" TO "' || UPPER(TRIM(P_BENEFICIARIO)) || '"';

        L_BLOQUE :=
            'BEGIN ' ||
            'ADMIN_ROLES.ADMINISTRACION_ORACLE_PKG.CONCEDER_PRIVILEGIO_OBJETO@' ||
            L_DBLINK ||
            '(:1,:2,:3,:4); END;';

        EXECUTE IMMEDIATE L_BLOQUE
            USING IN P_PRIVILEGIO,
                  IN P_OWNER,
                  IN P_OBJETO,
                  IN P_BENEFICIARIO;

        P_RESULTADO := 'OK';
        P_MENSAJE   := 'Privilegio concedido correctamente.';

    EXCEPTION
        WHEN OTHERS THEN
            P_RESULTADO := 'ERROR';
            P_MENSAJE   := SQLERRM;
    END CONCEDER_PRIVILEGIO_OBJETO;



    ------------------------------------------------------------------
    -- 12. REVOCAR PRIVILEGIO
    ------------------------------------------------------------------

    PROCEDURE REVOCAR_PRIVILEGIO_OBJETO (
        P_DBLINK       IN  VARCHAR2,
        P_PRIVILEGIO   IN  VARCHAR2,
        P_OWNER        IN  VARCHAR2,
        P_OBJETO       IN  VARCHAR2,
        P_BENEFICIARIO IN  VARCHAR2,
        P_RESULTADO    OUT VARCHAR2,
        P_MENSAJE      OUT VARCHAR2,
        P_SQL          OUT VARCHAR2
    )
    IS
        L_BLOQUE VARCHAR2(4000);
        L_DBLINK VARCHAR2(128);
    BEGIN

        L_DBLINK := VALIDAR_DBLINK(P_DBLINK);

        P_SQL :=
            'REVOKE ' || UPPER(TRIM(P_PRIVILEGIO)) ||
            ' ON "' || UPPER(TRIM(P_OWNER)) ||
            '"."' || UPPER(TRIM(P_OBJETO)) ||
            '" FROM "' || UPPER(TRIM(P_BENEFICIARIO)) || '"';

        L_BLOQUE :=
            'BEGIN ' ||
            'ADMIN_ROLES.ADMINISTRACION_ORACLE_PKG.REVOCAR_PRIVILEGIO_OBJETO@' ||
            L_DBLINK ||
            '(:1,:2,:3,:4); END;';

        EXECUTE IMMEDIATE L_BLOQUE
            USING IN P_PRIVILEGIO,
                  IN P_OWNER,
                  IN P_OBJETO,
                  IN P_BENEFICIARIO;

        P_RESULTADO := 'OK';
        P_MENSAJE   := 'Privilegio revocado correctamente.';

    EXCEPTION
        WHEN OTHERS THEN
            P_RESULTADO := 'ERROR';
            P_MENSAJE   := SQLERRM;
    END REVOCAR_PRIVILEGIO_OBJETO;


END ADMIN_REMOTA_PKG;
/