CREATE OR REPLACE PACKAGE AUDITORIA_PKG
AUTHID DEFINER
AS

    PROCEDURE REGISTRAR (
        P_SOLICITUD_ID    IN NUMBER,
        P_USUARIO_APEX    IN VARCHAR2,
        P_ROL_APLICACION  IN VARCHAR2,
        P_TIPO_OPERACION  IN VARCHAR2,
        P_OBJETO_AFECTADO IN VARCHAR2 DEFAULT NULL,
        P_DESTINATARIO    IN VARCHAR2 DEFAULT NULL,
        P_PRIVILEGIO      IN VARCHAR2 DEFAULT NULL,
        P_ESTADO          IN VARCHAR2,
        P_MENSAJE         IN VARCHAR2 DEFAULT NULL,
        P_SQL             IN VARCHAR2 DEFAULT NULL,
        P_TIEMPO_MS       IN NUMBER   DEFAULT NULL
    );

END AUDITORIA_PKG;
/

CREATE OR REPLACE PACKAGE BODY AUDITORIA_PKG
AS

    ------------------------------------------------------------------
    -- REGISTRAR
    ------------------------------------------------------------------
    PROCEDURE REGISTRAR (
        P_SOLICITUD_ID    IN NUMBER,
        P_USUARIO_APEX    IN VARCHAR2,
        P_ROL_APLICACION  IN VARCHAR2,
        P_TIPO_OPERACION  IN VARCHAR2,
        P_OBJETO_AFECTADO IN VARCHAR2 DEFAULT NULL,
        P_DESTINATARIO    IN VARCHAR2 DEFAULT NULL,
        P_PRIVILEGIO      IN VARCHAR2 DEFAULT NULL,
        P_ESTADO          IN VARCHAR2,
        P_MENSAJE         IN VARCHAR2 DEFAULT NULL,
        P_SQL             IN VARCHAR2 DEFAULT NULL,
        P_TIEMPO_MS       IN NUMBER   DEFAULT NULL
    )
    IS
        PRAGMA AUTONOMOUS_TRANSACTION;

        L_ESTADO VARCHAR2(20);
    BEGIN

        --------------------------------------------------------------
        -- 1. VALIDAR ESTADO
        --------------------------------------------------------------
        L_ESTADO := UPPER(TRIM(P_ESTADO));

        IF L_ESTADO NOT IN ('OK', 'ERROR') THEN
            RAISE_APPLICATION_ERROR(
                -20100,
                'Estado de auditoría no válido.'
            );
        END IF;


        --------------------------------------------------------------
        -- 2. VALIDAR TIPO DE OPERACIÓN
        --------------------------------------------------------------
        IF P_TIPO_OPERACION IS NULL THEN
            RAISE_APPLICATION_ERROR(
                -20101,
                'El tipo de operación es obligatorio.'
            );
        END IF;


        --------------------------------------------------------------
        -- 3. INSERTAR REGISTRO
        --------------------------------------------------------------
        INSERT INTO AUDITORIA_EJECUCION (
            SOLICITUD_ID,
            FECHA_EJECUCION,
            USUARIO_APEX,
            ROL_APLICACION,
            TIPO_OPERACION,
            OBJETO_AFECTADO,
            DESTINATARIO,
            PRIVILEGIO,
            ESTADO,
            MENSAJE_ERROR,
            SQL_EJECUTADO,
            TIEMPO_MS
        )
        VALUES (
            P_SOLICITUD_ID,
            SYSTIMESTAMP,
            UPPER(TRIM(P_USUARIO_APEX)),
            UPPER(TRIM(P_ROL_APLICACION)),
            UPPER(TRIM(P_TIPO_OPERACION)),
            UPPER(TRIM(P_OBJETO_AFECTADO)),
            UPPER(TRIM(P_DESTINATARIO)),
            UPPER(TRIM(P_PRIVILEGIO)),
            L_ESTADO,
            CASE
                WHEN L_ESTADO = 'ERROR'
                THEN SUBSTR(P_MENSAJE, 1, 4000)
                ELSE NULL
            END,
            SUBSTR(P_SQL, 1, 4000),
            P_TIEMPO_MS
        );

        COMMIT;

    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            RAISE;
    END REGISTRAR;

END AUDITORIA_PKG;
/