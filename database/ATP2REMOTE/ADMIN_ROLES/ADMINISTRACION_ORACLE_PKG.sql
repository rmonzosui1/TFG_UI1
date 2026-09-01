CREATE OR REPLACE PACKAGE ADMINISTRACION_ORACLE_PKG
AUTHID DEFINER
AS

    ------------------------------------------------------------------
    -- 1. CREAR ROL
    ------------------------------------------------------------------
    PROCEDURE CREAR_ROL (
        P_ROL IN VARCHAR2
    );


    ------------------------------------------------------------------
    -- 2. ELIMINAR ROL
    ------------------------------------------------------------------
    PROCEDURE ELIMINAR_ROL (
        P_ROL IN VARCHAR2
    );


    ------------------------------------------------------------------
    -- 3. CREAR USUARIO
    ------------------------------------------------------------------
    PROCEDURE CREAR_USUARIO (
        P_USUARIO  IN VARCHAR2,
        P_PASSWORD IN VARCHAR2
    );


    ------------------------------------------------------------------
    -- 4. ELIMINAR USUARIO
    ------------------------------------------------------------------
    PROCEDURE ELIMINAR_USUARIO (
        P_USUARIO IN VARCHAR2
    );


    ------------------------------------------------------------------
    -- 5. BLOQUEAR USUARIO
    ------------------------------------------------------------------
    PROCEDURE BLOQUEAR_USUARIO (
        P_USUARIO IN VARCHAR2
    );


    ------------------------------------------------------------------
    -- 6. DESBLOQUEAR USUARIO
    ------------------------------------------------------------------
    PROCEDURE DESBLOQUEAR_USUARIO (
        P_USUARIO IN VARCHAR2
    );


    ------------------------------------------------------------------
    -- 7. ASIGNAR ROL A USUARIO
    ------------------------------------------------------------------
    PROCEDURE ASIGNAR_ROL_USUARIO (
        P_ROL     IN VARCHAR2,
        P_USUARIO IN VARCHAR2
    );


    ------------------------------------------------------------------
    -- 8. REVOCAR ROL DE USUARIO
    ------------------------------------------------------------------
    PROCEDURE REVOCAR_ROL_USUARIO (
        P_ROL     IN VARCHAR2,
        P_USUARIO IN VARCHAR2
    );


    ------------------------------------------------------------------
    -- 9. ASIGNAR ROL A ROL
    ------------------------------------------------------------------
    PROCEDURE ASIGNAR_ROL_ROL (
        P_ROL_ORIGEN  IN VARCHAR2,
        P_ROL_DESTINO IN VARCHAR2
    );


    ------------------------------------------------------------------
    -- 10. REVOCAR ROL DE ROL
    ------------------------------------------------------------------
    PROCEDURE REVOCAR_ROL_ROL (
        P_ROL_ORIGEN  IN VARCHAR2,
        P_ROL_DESTINO IN VARCHAR2
    );


    ------------------------------------------------------------------
    -- 11. CONCEDER PRIVILEGIO SOBRE OBJETO
    ------------------------------------------------------------------
    PROCEDURE CONCEDER_PRIVILEGIO_OBJETO (
        P_PRIVILEGIO   IN VARCHAR2,
        P_OWNER        IN VARCHAR2,
        P_OBJETO       IN VARCHAR2,
        P_BENEFICIARIO IN VARCHAR2
    );


    ------------------------------------------------------------------
    -- 12. REVOCAR PRIVILEGIO SOBRE OBJETO
    ------------------------------------------------------------------
    PROCEDURE REVOCAR_PRIVILEGIO_OBJETO (
        P_PRIVILEGIO   IN VARCHAR2,
        P_OWNER        IN VARCHAR2,
        P_OBJETO       IN VARCHAR2,
        P_BENEFICIARIO IN VARCHAR2
    );

END ADMINISTRACION_ORACLE_PKG;
/


CREATE OR REPLACE PACKAGE BODY ADMINISTRACION_ORACLE_PKG
AS

    ------------------------------------------------------------------
    -- VALIDAR IDENTIFICADOR ORACLE
    ------------------------------------------------------------------
    FUNCTION VALIDAR_NOMBRE (
        P_NOMBRE IN VARCHAR2
    ) RETURN VARCHAR2
    IS
        L_NOMBRE VARCHAR2(128);
    BEGIN

        IF P_NOMBRE IS NULL
           OR TRIM(P_NOMBRE) IS NULL
        THEN
            RAISE_APPLICATION_ERROR(
                -20001,
                'El nombre no puede ser nulo.'
            );
        END IF;

        L_NOMBRE := UPPER(TRIM(P_NOMBRE));

        RETURN DBMS_ASSERT.SIMPLE_SQL_NAME(L_NOMBRE);

    END VALIDAR_NOMBRE;


    ------------------------------------------------------------------
    -- VALIDAR PRIVILEGIO
    ------------------------------------------------------------------
    FUNCTION VALIDAR_PRIVILEGIO (
        P_PRIVILEGIO IN VARCHAR2
    ) RETURN VARCHAR2
    IS
        L_PRIVILEGIO VARCHAR2(30);
    BEGIN

        IF P_PRIVILEGIO IS NULL
           OR TRIM(P_PRIVILEGIO) IS NULL
        THEN
            RAISE_APPLICATION_ERROR(
                -20002,
                'El privilegio no puede ser nulo.'
            );
        END IF;

        L_PRIVILEGIO := UPPER(TRIM(P_PRIVILEGIO));

        IF L_PRIVILEGIO NOT IN (
            'SELECT',
            'INSERT',
            'UPDATE',
            'DELETE'
        )
        THEN
            RAISE_APPLICATION_ERROR(
                -20003,
                'Privilegio no permitido: ' || L_PRIVILEGIO
            );
        END IF;

        RETURN L_PRIVILEGIO;

    END VALIDAR_PRIVILEGIO;


    ------------------------------------------------------------------
    -- GENERAR IDENTIFICADOR ENTRE COMILLAS
    ------------------------------------------------------------------
    FUNCTION ENQUOTE_NOMBRE (
        P_NOMBRE IN VARCHAR2
    ) RETURN VARCHAR2
    IS
    BEGIN

        RETURN DBMS_ASSERT.ENQUOTE_NAME(
            VALIDAR_NOMBRE(P_NOMBRE),
            FALSE
        );

    END ENQUOTE_NOMBRE;


    ------------------------------------------------------------------
    -- 1. CREAR ROL
    ------------------------------------------------------------------
    PROCEDURE CREAR_ROL (
        P_ROL IN VARCHAR2
    )
    IS
        L_SQL VARCHAR2(4000);
    BEGIN

        L_SQL :=
            'CREATE ROLE ' ||
            ENQUOTE_NOMBRE(P_ROL);

        EXECUTE IMMEDIATE L_SQL;

    END CREAR_ROL;


    ------------------------------------------------------------------
    -- 2. ELIMINAR ROL
    ------------------------------------------------------------------
    PROCEDURE ELIMINAR_ROL (
        P_ROL IN VARCHAR2
    )
    IS
        L_SQL VARCHAR2(4000);
    BEGIN

        L_SQL :=
            'DROP ROLE ' ||
            ENQUOTE_NOMBRE(P_ROL);

        EXECUTE IMMEDIATE L_SQL;

    END ELIMINAR_ROL;


    ------------------------------------------------------------------
    -- 3. CREAR USUARIO
    ------------------------------------------------------------------
    PROCEDURE CREAR_USUARIO (
        P_USUARIO  IN VARCHAR2,
        P_PASSWORD IN VARCHAR2
    )
    IS
        L_SQL VARCHAR2(4000);
    BEGIN

        IF P_PASSWORD IS NULL
           OR TRIM(P_PASSWORD) IS NULL
        THEN
            RAISE_APPLICATION_ERROR(
                -20004,
                'La contraseña no puede ser nula.'
            );
        END IF;

        L_SQL :=
            'CREATE USER ' ||
            ENQUOTE_NOMBRE(P_USUARIO) ||
            ' IDENTIFIED BY ' ||
            DBMS_ASSERT.ENQUOTE_NAME(
                P_PASSWORD,
                FALSE
            );

        EXECUTE IMMEDIATE L_SQL;

    END CREAR_USUARIO;


    ------------------------------------------------------------------
    -- 4. ELIMINAR USUARIO
    ------------------------------------------------------------------
    PROCEDURE ELIMINAR_USUARIO (
        P_USUARIO IN VARCHAR2
    )
    IS
        L_SQL VARCHAR2(4000);
    BEGIN

        L_SQL :=
            'DROP USER ' ||
            ENQUOTE_NOMBRE(P_USUARIO);

        EXECUTE IMMEDIATE L_SQL;

    END ELIMINAR_USUARIO;


    ------------------------------------------------------------------
    -- 5. BLOQUEAR USUARIO
    ------------------------------------------------------------------
    PROCEDURE BLOQUEAR_USUARIO (
        P_USUARIO IN VARCHAR2
    )
    IS
        L_SQL VARCHAR2(4000);
    BEGIN

        L_SQL :=
            'ALTER USER ' ||
            ENQUOTE_NOMBRE(P_USUARIO) ||
            ' ACCOUNT LOCK';

        EXECUTE IMMEDIATE L_SQL;

    END BLOQUEAR_USUARIO;


    ------------------------------------------------------------------
    -- 6. DESBLOQUEAR USUARIO
    ------------------------------------------------------------------
    PROCEDURE DESBLOQUEAR_USUARIO (
        P_USUARIO IN VARCHAR2
    )
    IS
        L_SQL VARCHAR2(4000);
    BEGIN

        L_SQL :=
            'ALTER USER ' ||
            ENQUOTE_NOMBRE(P_USUARIO) ||
            ' ACCOUNT UNLOCK';

        EXECUTE IMMEDIATE L_SQL;

    END DESBLOQUEAR_USUARIO;


    ------------------------------------------------------------------
    -- 7. ASIGNAR ROL A USUARIO
    ------------------------------------------------------------------
    PROCEDURE ASIGNAR_ROL_USUARIO (
        P_ROL     IN VARCHAR2,
        P_USUARIO IN VARCHAR2
    )
    IS
        L_SQL VARCHAR2(4000);
    BEGIN

        L_SQL :=
            'GRANT ' ||
            ENQUOTE_NOMBRE(P_ROL) ||
            ' TO ' ||
            ENQUOTE_NOMBRE(P_USUARIO);

        EXECUTE IMMEDIATE L_SQL;

    END ASIGNAR_ROL_USUARIO;


    ------------------------------------------------------------------
    -- 8. REVOCAR ROL DE USUARIO
    ------------------------------------------------------------------
    PROCEDURE REVOCAR_ROL_USUARIO (
        P_ROL     IN VARCHAR2,
        P_USUARIO IN VARCHAR2
    )
    IS
        L_SQL VARCHAR2(4000);
    BEGIN

        L_SQL :=
            'REVOKE ' ||
            ENQUOTE_NOMBRE(P_ROL) ||
            ' FROM ' ||
            ENQUOTE_NOMBRE(P_USUARIO);

        EXECUTE IMMEDIATE L_SQL;

    END REVOCAR_ROL_USUARIO;


    ------------------------------------------------------------------
    -- 9. ASIGNAR ROL A ROL
    ------------------------------------------------------------------
    PROCEDURE ASIGNAR_ROL_ROL (
        P_ROL_ORIGEN  IN VARCHAR2,
        P_ROL_DESTINO IN VARCHAR2
    )
    IS
        L_SQL VARCHAR2(4000);
    BEGIN

        L_SQL :=
            'GRANT ' ||
            ENQUOTE_NOMBRE(P_ROL_ORIGEN) ||
            ' TO ' ||
            ENQUOTE_NOMBRE(P_ROL_DESTINO);

        EXECUTE IMMEDIATE L_SQL;

    END ASIGNAR_ROL_ROL;


    ------------------------------------------------------------------
    -- 10. REVOCAR ROL DE ROL
    ------------------------------------------------------------------
    PROCEDURE REVOCAR_ROL_ROL (
        P_ROL_ORIGEN  IN VARCHAR2,
        P_ROL_DESTINO IN VARCHAR2
    )f
    IS
        L_SQL VARCHAR2(4000);
    BEGIN

        L_SQL :=
            'REVOKE ' ||
            ENQUOTE_NOMBRE(P_ROL_ORIGEN) ||
            ' FROM ' ||
            ENQUOTE_NOMBRE(P_ROL_DESTINO);

        EXECUTE IMMEDIATE L_SQL;

    END REVOCAR_ROL_ROL;


    ------------------------------------------------------------------
    -- 11. CONCEDER PRIVILEGIO SOBRE OBJETO
    ------------------------------------------------------------------
    PROCEDURE CONCEDER_PRIVILEGIO_OBJETO (
        P_PRIVILEGIO   IN VARCHAR2,
        P_OWNER        IN VARCHAR2,
        P_OBJETO       IN VARCHAR2,
        P_BENEFICIARIO IN VARCHAR2
    )
    IS
        L_SQL        VARCHAR2(4000);
        L_PRIVILEGIO VARCHAR2(30);
    BEGIN

        L_PRIVILEGIO :=
            VALIDAR_PRIVILEGIO(P_PRIVILEGIO);

        L_SQL :=
            'GRANT ' ||
            L_PRIVILEGIO ||
            ' ON ' ||
            ENQUOTE_NOMBRE(P_OWNER) ||
            '.' ||
            ENQUOTE_NOMBRE(P_OBJETO) ||
            ' TO ' ||
            ENQUOTE_NOMBRE(P_BENEFICIARIO);

        EXECUTE IMMEDIATE L_SQL;

    END CONCEDER_PRIVILEGIO_OBJETO;


    ------------------------------------------------------------------
    -- 12. REVOCAR PRIVILEGIO SOBRE OBJETO
    ------------------------------------------------------------------
    PROCEDURE REVOCAR_PRIVILEGIO_OBJETO (
        P_PRIVILEGIO   IN VARCHAR2,
        P_OWNER        IN VARCHAR2,
        P_OBJETO       IN VARCHAR2,
        P_BENEFICIARIO IN VARCHAR2
    )
    IS
        L_SQL        VARCHAR2(4000);
        L_PRIVILEGIO VARCHAR2(30);
    BEGIN

        L_PRIVILEGIO :=
            VALIDAR_PRIVILEGIO(P_PRIVILEGIO);

        L_SQL :=
            'REVOKE ' ||
            L_PRIVILEGIO ||
            ' ON ' ||
            ENQUOTE_NOMBRE(P_OWNER) ||
            '.' ||
            ENQUOTE_NOMBRE(P_OBJETO) ||
            ' FROM ' ||
            ENQUOTE_NOMBRE(P_BENEFICIARIO);

        EXECUTE IMMEDIATE L_SQL;

    END REVOCAR_PRIVILEGIO_OBJETO;

END ADMINISTRACION_ORACLE_PKG;
/