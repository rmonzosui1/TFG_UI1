CREATE OR REPLACE PACKAGE FLUJO_APROBACION_PKG
AUTHID DEFINER
AS

    ------------------------------------------------------------------
    -- CREAR SOLICITUD
    ------------------------------------------------------------------
    PROCEDURE CREAR_SOLICITUD (
        P_TIPO_OPERACION      IN  VARCHAR2,
        P_PARAMETRO_1         IN  VARCHAR2 DEFAULT NULL,
        P_PARAMETRO_2         IN  VARCHAR2 DEFAULT NULL,
        P_PARAMETRO_3         IN  VARCHAR2 DEFAULT NULL,
        P_PARAMETRO_4         IN  VARCHAR2 DEFAULT NULL,
        P_OBSERVACIONES       IN  VARCHAR2 DEFAULT NULL,
        P_USUARIO_SOLICITANTE IN  VARCHAR2,

        P_SOLICITUD_ID        OUT NUMBER,
        P_RESULTADO           OUT VARCHAR2,
        P_MENSAJE             OUT VARCHAR2
    );


    ------------------------------------------------------------------
    -- APROBAR SOLICITUD
    ------------------------------------------------------------------
    PROCEDURE APROBAR_SOLICITUD (
        P_SOLICITUD_ID       IN  NUMBER,
        P_USUARIO_APROBADOR  IN  VARCHAR2,
        P_OBSERVACIONES      IN  VARCHAR2 DEFAULT NULL,

        P_RESULTADO          OUT VARCHAR2,
        P_MENSAJE            OUT VARCHAR2
    );


    ------------------------------------------------------------------
    -- RECHAZAR SOLICITUD
    ------------------------------------------------------------------
    PROCEDURE RECHAZAR_SOLICITUD (
        P_SOLICITUD_ID       IN  NUMBER,
        P_USUARIO_APROBADOR  IN  VARCHAR2,
        P_OBSERVACIONES      IN  VARCHAR2,

        P_RESULTADO          OUT VARCHAR2,
        P_MENSAJE            OUT VARCHAR2
    );


    ------------------------------------------------------------------
    -- CANCELAR SOLICITUD
    ------------------------------------------------------------------
    PROCEDURE CANCELAR_SOLICITUD (
        P_SOLICITUD_ID IN  NUMBER,
        P_USUARIO      IN  VARCHAR2,
        P_OBSERVACIONES IN VARCHAR2 DEFAULT NULL,

        P_RESULTADO    OUT VARCHAR2,
        P_MENSAJE      OUT VARCHAR2
    );


    ------------------------------------------------------------------
    -- EJECUTAR SOLICITUD
    --
    -- P_DBLINK indica la base remota sobre la que ejecutar.
    --
    -- P_PASSWORD_USUARIO únicamente se utiliza para CREAR_USUARIO.
    -- Nunca se almacena en SOLICITUD ni AUDITORIA.
    ------------------------------------------------------------------
    PROCEDURE EJECUTAR_SOLICITUD (
        P_SOLICITUD_ID     IN  NUMBER,
        P_USUARIO_EJECUTOR IN  VARCHAR2,
        P_DBLINK           IN  VARCHAR2,
        P_PASSWORD_USUARIO IN  VARCHAR2 DEFAULT NULL,

        P_RESULTADO        OUT VARCHAR2,
        P_MENSAJE          OUT VARCHAR2
    );


    FUNCTION ES_ADMINISTRADOR (
        P_USUARIO IN VARCHAR2
    ) RETURN BOOLEAN;


    FUNCTION ES_APROBADOR (
            P_USUARIO IN VARCHAR2
        ) RETURN BOOLEAN;

    FUNCTION ES_EJECUTOR (
        P_USUARIO IN VARCHAR2
    ) RETURN BOOLEAN;

    FUNCTION ES_AUDITOR (
        P_USUARIO IN VARCHAR2
    ) RETURN BOOLEAN;


END FLUJO_APROBACION_PKG;
/

CREATE OR REPLACE PACKAGE BODY FLUJO_APROBACION_PKG
AS

    ------------------------------------------------------------------
    -- CONSTANTES
    ------------------------------------------------------------------
    C_SUCCESS CONSTANT VARCHAR2(10) := 'OK';
    C_ERROR   CONSTANT VARCHAR2(10) := 'ERROR';


    ------------------------------------------------------------------
    -- NORMALIZAR USUARIO
    ------------------------------------------------------------------
    FUNCTION NORMALIZAR_USUARIO (
        P_USUARIO IN VARCHAR2
    ) RETURN VARCHAR2
    IS
    BEGIN

        IF P_USUARIO IS NULL
           OR TRIM(P_USUARIO) IS NULL
        THEN
            RAISE_APPLICATION_ERROR(
                -20200,
                'El usuario es obligatorio.'
            );
        END IF;

        RETURN UPPER(TRIM(P_USUARIO));

    END NORMALIZAR_USUARIO;


    ------------------------------------------------------------------
    -- OPERACIÓN PERMITIDA
    ------------------------------------------------------------------
    FUNCTION OPERACION_PERMITIDA (
        P_TIPO_OPERACION IN VARCHAR2
    ) RETURN BOOLEAN
    IS
        L_OPERACION VARCHAR2(50);
    BEGIN

        L_OPERACION := UPPER(TRIM(P_TIPO_OPERACION));

        RETURN L_OPERACION IN (
            'CREAR_ROL',
            'ELIMINAR_ROL',
            'CREAR_USUARIO',
            'ELIMINAR_USUARIO',
            'BLOQUEAR_USUARIO',
            'DESBLOQUEAR_USUARIO',
            'ASIGNAR_ROL_USUARIO',
            'REVOCAR_ROL_USUARIO',
            'ASIGNAR_ROL_ROL',
            'REVOCAR_ROL_ROL',
            'CONCEDER_PRIVILEGIO_OBJETO',
            'REVOCAR_PRIVILEGIO_OBJETO'
        );

    END OPERACION_PERMITIDA;


    ------------------------------------------------------------------
    -- COMPROBAR ROL DE APLICACIÓN
    ------------------------------------------------------------------
    FUNCTION TIENE_ROL_APLICACION (
        P_USUARIO IN VARCHAR2,
        P_ROL     IN VARCHAR2
    ) RETURN BOOLEAN
    IS
        L_COUNT NUMBER;
    BEGIN

        SELECT COUNT(*)
          INTO L_COUNT
          FROM USUARIO_APLICACION
         WHERE UPPER(USUARIO_APEX)   = UPPER(TRIM(P_USUARIO))
           AND UPPER(ROL_APLICACION) = UPPER(TRIM(P_ROL))
           AND ACTIVO = 'S';

        RETURN L_COUNT > 0;

    END TIENE_ROL_APLICACION;



    ------------------------------------------------------------------
    -- AUDITOR
    ------------------------------------------------------------------
    FUNCTION ES_AUDITOR (
        P_USUARIO IN VARCHAR2
    ) RETURN BOOLEAN
    IS
    BEGIN

        RETURN TIENE_ROL_APLICACION(
            P_USUARIO,
            'ROL_AUDITOR'
        );

    END ES_AUDITOR;


    ------------------------------------------------------------------
    -- ADMINISTRADOR
    ------------------------------------------------------------------
    FUNCTION ES_ADMINISTRADOR (
        P_USUARIO IN VARCHAR2
    ) RETURN BOOLEAN
    IS
    BEGIN

        RETURN TIENE_ROL_APLICACION(
            P_USUARIO,
            'ROL_ADMINISTRADOR'
        );

    END ES_ADMINISTRADOR;


    ------------------------------------------------------------------
    -- EJECUTOR
    ------------------------------------------------------------------
    FUNCTION ES_EJECUTOR (
        P_USUARIO IN VARCHAR2
    ) RETURN BOOLEAN
    IS
    BEGIN

        RETURN (
            TIENE_ROL_APLICACION(
                P_USUARIO,
                'ROL_EJECUTOR'
            )
            OR
            ES_ADMINISTRADOR(P_USUARIO)
        );

    END ES_EJECUTOR;


    ------------------------------------------------------------------
    -- APROBADOR
    ------------------------------------------------------------------
    FUNCTION ES_APROBADOR (
        P_USUARIO IN VARCHAR2
    ) RETURN BOOLEAN
    IS
    BEGIN

        RETURN (
            TIENE_ROL_APLICACION(
                P_USUARIO,
                'ROL_APROBADOR'
            )
            OR
            ES_ADMINISTRADOR(P_USUARIO)
        );

    END ES_APROBADOR;


    ------------------------------------------------------------------
    -- OBTENER ROL PARA AUDITORÍA
    ------------------------------------------------------------------
    FUNCTION OBTENER_ROL_APLICACION (
        P_USUARIO IN VARCHAR2
    ) RETURN VARCHAR2
    IS
    BEGIN

        IF ES_ADMINISTRADOR(P_USUARIO) THEN
            RETURN 'ROL_ADMINISTRADOR';

        ELSIF TIENE_ROL_APLICACION(
            P_USUARIO,
            'ROL_APROBADOR'
        ) THEN
            RETURN 'ROL_APROBADOR';

        ELSIF TIENE_ROL_APLICACION(
            P_USUARIO,
            'ROL_EJECUTOR'
        ) THEN
            RETURN 'ROL_EJECUTOR';

        ELSIF TIENE_ROL_APLICACION(
            P_USUARIO,
            'ROL_AUDITOR'
        ) THEN
            RETURN 'ROL_AUDITOR';

        ELSE
            RETURN NULL;

        END IF;

    END OBTENER_ROL_APLICACION;


    ------------------------------------------------------------------
-- REGISTRAR EVENTO
------------------------------------------------------------------
PROCEDURE REGISTRAR_EVENTO (
    P_SOLICITUD_ID  IN NUMBER,
    P_USUARIO_APEX  IN VARCHAR2,
    P_TIPO_EVENTO   IN VARCHAR2,
    P_OBSERVACIONES IN VARCHAR2 DEFAULT NULL
)
IS
    L_ROL_APLICACION VARCHAR2(50);
BEGIN

    --------------------------------------------------------------
    -- Obtener el rol fuera de la sentencia SQL
    --------------------------------------------------------------
    L_ROL_APLICACION :=
        OBTENER_ROL_APLICACION(P_USUARIO_APEX);


    --------------------------------------------------------------
    -- Registrar evento
    --------------------------------------------------------------
    INSERT INTO SOLICITUD_EVENTO (
        SOLICITUD_ID,
        FECHA_EVENTO,
        USUARIO_APEX,
        ROL_APLICACION,
        TIPO_EVENTO,
        OBSERVACIONES
    )
    VALUES (
        P_SOLICITUD_ID,
        SYSTIMESTAMP,
        UPPER(TRIM(P_USUARIO_APEX)),
        L_ROL_APLICACION,
        UPPER(TRIM(P_TIPO_EVENTO)),
        SUBSTR(P_OBSERVACIONES, 1, 4000)
    );

END REGISTRAR_EVENTO;

    ------------------------------------------------------------------
    -- VALIDAR PARÁMETROS
    ------------------------------------------------------------------
    PROCEDURE VALIDAR_PARAMETROS_SOLICITUD (
        P_TIPO_OPERACION IN VARCHAR2,
        P_PARAMETRO_1    IN VARCHAR2,
        P_PARAMETRO_2    IN VARCHAR2,
        P_PARAMETRO_3    IN VARCHAR2,
        P_PARAMETRO_4    IN VARCHAR2
    )
    IS
        L_OPERACION VARCHAR2(50);
    BEGIN

        L_OPERACION := UPPER(TRIM(P_TIPO_OPERACION));

        IF L_OPERACION IN (
            'CREAR_ROL',
            'ELIMINAR_ROL',
            'CREAR_USUARIO',
            'ELIMINAR_USUARIO',
            'BLOQUEAR_USUARIO',
            'DESBLOQUEAR_USUARIO'
        )
        THEN

            IF P_PARAMETRO_1 IS NULL
               OR TRIM(P_PARAMETRO_1) IS NULL
            THEN
                RAISE_APPLICATION_ERROR(
                    -20210,
                    'El parámetro principal es obligatorio.'
                );
            END IF;


        ELSIF L_OPERACION IN (
            'ASIGNAR_ROL_USUARIO',
            'REVOCAR_ROL_USUARIO',
            'ASIGNAR_ROL_ROL',
            'REVOCAR_ROL_ROL'
        )
        THEN

            IF P_PARAMETRO_1 IS NULL
               OR P_PARAMETRO_2 IS NULL
            THEN
                RAISE_APPLICATION_ERROR(
                    -20211,
                    'Los dos parámetros son obligatorios.'
                );
            END IF;


        ELSIF L_OPERACION IN (
            'CONCEDER_PRIVILEGIO_OBJETO',
            'REVOCAR_PRIVILEGIO_OBJETO'
        )
        THEN

            IF P_PARAMETRO_1 IS NULL
               OR P_PARAMETRO_2 IS NULL
               OR P_PARAMETRO_3 IS NULL
               OR P_PARAMETRO_4 IS NULL
            THEN
                RAISE_APPLICATION_ERROR(
                    -20212,
                    'Privilegio, propietario, objeto y destinatario '
                    || 'son obligatorios.'
                );
            END IF;

        END IF;

    END VALIDAR_PARAMETROS_SOLICITUD;


    ------------------------------------------------------------------
    -- CREAR SOLICITUD
    ------------------------------------------------------------------
    PROCEDURE CREAR_SOLICITUD (
        P_TIPO_OPERACION      IN  VARCHAR2,
        P_PARAMETRO_1         IN  VARCHAR2 DEFAULT NULL,
        P_PARAMETRO_2         IN  VARCHAR2 DEFAULT NULL,
        P_PARAMETRO_3         IN  VARCHAR2 DEFAULT NULL,
        P_PARAMETRO_4         IN  VARCHAR2 DEFAULT NULL,
        P_OBSERVACIONES       IN  VARCHAR2 DEFAULT NULL,
        P_USUARIO_SOLICITANTE IN  VARCHAR2,

        P_SOLICITUD_ID        OUT NUMBER,
        P_RESULTADO           OUT VARCHAR2,
        P_MENSAJE             OUT VARCHAR2
    )
    IS
        L_USUARIO   VARCHAR2(255);
        L_OPERACION VARCHAR2(50);
        L_ROL       VARCHAR2(50);
    BEGIN

        P_SOLICITUD_ID := NULL;
        P_RESULTADO    := NULL;
        P_MENSAJE      := NULL;

        L_USUARIO :=
            NORMALIZAR_USUARIO(P_USUARIO_SOLICITANTE);

        L_OPERACION :=
            UPPER(TRIM(P_TIPO_OPERACION));


        IF NOT ES_EJECUTOR(L_USUARIO) THEN
            P_RESULTADO := C_ERROR;
            P_MENSAJE :=
                'El usuario no tiene permisos para crear solicitudes.';
            RETURN;
        END IF;


        IF NOT OPERACION_PERMITIDA(L_OPERACION) THEN
            P_RESULTADO := C_ERROR;
            P_MENSAJE :=
                'El tipo de operación solicitado no está permitido.';
            RETURN;
        END IF;


        VALIDAR_PARAMETROS_SOLICITUD(
            L_OPERACION,
            P_PARAMETRO_1,
            P_PARAMETRO_2,
            P_PARAMETRO_3,
            P_PARAMETRO_4
        );


        L_ROL :=
            OBTENER_ROL_APLICACION(L_USUARIO);


        INSERT INTO SOLICITUD (
            FECHA_SOLICITUD,
            USUARIO_SOLICITANTE,
            ROL_SOLICITANTE,
            TIPO_OPERACION,

            PARAMETRO_1,
            PARAMETRO_2,
            PARAMETRO_3,
            PARAMETRO_4,

            OBSERVACIONES,
            ESTADO
        )
        VALUES (
            SYSTIMESTAMP,
            L_USUARIO,
            L_ROL,
            L_OPERACION,

            UPPER(TRIM(P_PARAMETRO_1)),
            UPPER(TRIM(P_PARAMETRO_2)),
            UPPER(TRIM(P_PARAMETRO_3)),
            UPPER(TRIM(P_PARAMETRO_4)),

            SUBSTR(P_OBSERVACIONES, 1, 4000),
            'PENDIENTE'
        )
        RETURNING SOLICITUD_ID
        INTO P_SOLICITUD_ID;


        REGISTRAR_EVENTO(
            P_SOLICITUD_ID  => P_SOLICITUD_ID,
            P_USUARIO_APEX  => L_USUARIO,
            P_TIPO_EVENTO   => 'CREADA',
            P_OBSERVACIONES => P_OBSERVACIONES
        );


        COMMIT;

        P_RESULTADO := C_SUCCESS;
        P_MENSAJE :=
            'Solicitud '
            || P_SOLICITUD_ID
            || ' creada correctamente.';

    EXCEPTION
        WHEN OTHERS THEN

            ROLLBACK;

            P_SOLICITUD_ID := NULL;
            P_RESULTADO    := C_ERROR;
            P_MENSAJE      := SQLERRM;

    END CREAR_SOLICITUD;


    ------------------------------------------------------------------
    -- APROBAR SOLICITUD
    ------------------------------------------------------------------
    PROCEDURE APROBAR_SOLICITUD (
        P_SOLICITUD_ID       IN  NUMBER,
        P_USUARIO_APROBADOR  IN  VARCHAR2,
        P_OBSERVACIONES      IN  VARCHAR2 DEFAULT NULL,

        P_RESULTADO          OUT VARCHAR2,
        P_MENSAJE            OUT VARCHAR2
    )
    IS
        L_USUARIO     VARCHAR2(255);
        L_SOLICITANTE VARCHAR2(255);
        L_ESTADO      VARCHAR2(30);
    BEGIN

        P_RESULTADO := NULL;
        P_MENSAJE   := NULL;

        L_USUARIO :=
            NORMALIZAR_USUARIO(P_USUARIO_APROBADOR);


        IF NOT ES_APROBADOR(L_USUARIO) THEN
            P_RESULTADO := C_ERROR;
            P_MENSAJE :=
                'El usuario no tiene permisos para aprobar solicitudes.';
            RETURN;
        END IF;


        BEGIN

            SELECT
                USUARIO_SOLICITANTE,
                ESTADO
            INTO
                L_SOLICITANTE,
                L_ESTADO
            FROM SOLICITUD
            WHERE SOLICITUD_ID = P_SOLICITUD_ID
            FOR UPDATE;

        EXCEPTION
            WHEN NO_DATA_FOUND THEN

                P_RESULTADO := C_ERROR;
                P_MENSAJE :=
                    'La solicitud no existe.';
                RETURN;
        END;


        IF L_ESTADO <> 'PENDIENTE' THEN
            P_RESULTADO := C_ERROR;
            P_MENSAJE :=
                'Solo pueden aprobarse solicitudes pendientes.';
            RETURN;
        END IF;


        IF UPPER(L_SOLICITANTE) = L_USUARIO THEN
            P_RESULTADO := C_ERROR;
            P_MENSAJE :=
                'No se permite aprobar una solicitud propia.';
            RETURN;
        END IF;


        UPDATE SOLICITUD
           SET ESTADO                   = 'APROBADA',
               USUARIO_APROBADOR        = L_USUARIO,
               FECHA_APROBACION         = SYSTIMESTAMP,
               OBSERVACIONES_APROBACION =
                   SUBSTR(P_OBSERVACIONES, 1, 4000)
         WHERE SOLICITUD_ID = P_SOLICITUD_ID;


        REGISTRAR_EVENTO(
            P_SOLICITUD_ID  => P_SOLICITUD_ID,
            P_USUARIO_APEX  => L_USUARIO,
            P_TIPO_EVENTO   => 'APROBADA',
            P_OBSERVACIONES => P_OBSERVACIONES
        );


        COMMIT;

        P_RESULTADO := C_SUCCESS;
        P_MENSAJE :=
            'Solicitud aprobada correctamente.';

    EXCEPTION
        WHEN OTHERS THEN

            ROLLBACK;

            P_RESULTADO := C_ERROR;
            P_MENSAJE   := SQLERRM;

    END APROBAR_SOLICITUD;


    ------------------------------------------------------------------
    -- RECHAZAR SOLICITUD
    ------------------------------------------------------------------
    PROCEDURE RECHAZAR_SOLICITUD (
        P_SOLICITUD_ID       IN  NUMBER,
        P_USUARIO_APROBADOR  IN  VARCHAR2,
        P_OBSERVACIONES      IN  VARCHAR2,

        P_RESULTADO          OUT VARCHAR2,
        P_MENSAJE            OUT VARCHAR2
    )
    IS
        L_USUARIO     VARCHAR2(255);
        L_SOLICITANTE VARCHAR2(255);
        L_ESTADO      VARCHAR2(30);
    BEGIN

        P_RESULTADO := NULL;
        P_MENSAJE   := NULL;

        L_USUARIO :=
            NORMALIZAR_USUARIO(P_USUARIO_APROBADOR);


        IF NOT ES_APROBADOR(L_USUARIO) THEN
            P_RESULTADO := C_ERROR;
            P_MENSAJE :=
                'El usuario no tiene permisos para rechazar solicitudes.';
            RETURN;
        END IF;


        IF P_OBSERVACIONES IS NULL
           OR TRIM(P_OBSERVACIONES) IS NULL
        THEN
            P_RESULTADO := C_ERROR;
            P_MENSAJE :=
                'Debe indicar el motivo del rechazo.';
            RETURN;
        END IF;


        BEGIN

            SELECT
                USUARIO_SOLICITANTE,
                ESTADO
            INTO
                L_SOLICITANTE,
                L_ESTADO
            FROM SOLICITUD
            WHERE SOLICITUD_ID = P_SOLICITUD_ID
            FOR UPDATE;

        EXCEPTION
            WHEN NO_DATA_FOUND THEN

                P_RESULTADO := C_ERROR;
                P_MENSAJE :=
                    'La solicitud no existe.';
                RETURN;
        END;


        IF L_ESTADO <> 'PENDIENTE' THEN
            P_RESULTADO := C_ERROR;
            P_MENSAJE :=
                'Solo pueden rechazarse solicitudes pendientes.';
            RETURN;
        END IF;


        IF UPPER(L_SOLICITANTE) = L_USUARIO THEN
            P_RESULTADO := C_ERROR;
            P_MENSAJE :=
                'No se permite rechazar una solicitud propia.';
            RETURN;
        END IF;


        UPDATE SOLICITUD
           SET ESTADO                   = 'RECHAZADA',
               USUARIO_APROBADOR        = L_USUARIO,
               FECHA_APROBACION         = SYSTIMESTAMP,
               OBSERVACIONES_APROBACION =
                   SUBSTR(P_OBSERVACIONES, 1, 4000)
         WHERE SOLICITUD_ID = P_SOLICITUD_ID;


        REGISTRAR_EVENTO(
            P_SOLICITUD_ID  => P_SOLICITUD_ID,
            P_USUARIO_APEX  => L_USUARIO,
            P_TIPO_EVENTO   => 'RECHAZADA',
            P_OBSERVACIONES => P_OBSERVACIONES
        );


        COMMIT;

        P_RESULTADO := C_SUCCESS;
        P_MENSAJE :=
            'Solicitud rechazada correctamente.';

    EXCEPTION
        WHEN OTHERS THEN

            ROLLBACK;

            P_RESULTADO := C_ERROR;
            P_MENSAJE   := SQLERRM;

    END RECHAZAR_SOLICITUD;


    ------------------------------------------------------------------
    -- CANCELAR SOLICITUD
    ------------------------------------------------------------------
    PROCEDURE CANCELAR_SOLICITUD (
        P_SOLICITUD_ID  IN  NUMBER,
        P_USUARIO       IN  VARCHAR2,
        P_OBSERVACIONES IN  VARCHAR2 DEFAULT NULL,

        P_RESULTADO     OUT VARCHAR2,
        P_MENSAJE       OUT VARCHAR2
    )
    IS
        L_USUARIO     VARCHAR2(255);
        L_SOLICITANTE VARCHAR2(255);
        L_ESTADO      VARCHAR2(30);
    BEGIN

        P_RESULTADO := NULL;
        P_MENSAJE   := NULL;

        L_USUARIO :=
            NORMALIZAR_USUARIO(P_USUARIO);


        BEGIN

            SELECT
                USUARIO_SOLICITANTE,
                ESTADO
            INTO
                L_SOLICITANTE,
                L_ESTADO
            FROM SOLICITUD
            WHERE SOLICITUD_ID = P_SOLICITUD_ID
            FOR UPDATE;

        EXCEPTION
            WHEN NO_DATA_FOUND THEN

                P_RESULTADO := C_ERROR;
                P_MENSAJE :=
                    'La solicitud no existe.';
                RETURN;
        END;


        IF L_ESTADO <> 'PENDIENTE' THEN
            P_RESULTADO := C_ERROR;
            P_MENSAJE :=
                'Solo pueden cancelarse solicitudes pendientes.';
            RETURN;
        END IF;


        IF UPPER(L_SOLICITANTE) <> L_USUARIO
           AND NOT ES_ADMINISTRADOR(L_USUARIO)
        THEN
            P_RESULTADO := C_ERROR;
            P_MENSAJE :=
                'Solo el solicitante o un administrador '
                || 'puede cancelar la solicitud.';
            RETURN;
        END IF;


        UPDATE SOLICITUD
           SET ESTADO = 'CANCELADA'
         WHERE SOLICITUD_ID = P_SOLICITUD_ID;


        REGISTRAR_EVENTO(
            P_SOLICITUD_ID  => P_SOLICITUD_ID,
            P_USUARIO_APEX  => L_USUARIO,
            P_TIPO_EVENTO   => 'CANCELADA',
            P_OBSERVACIONES => P_OBSERVACIONES
        );


        COMMIT;

        P_RESULTADO := C_SUCCESS;
        P_MENSAJE :=
            'Solicitud cancelada correctamente.';

    EXCEPTION
        WHEN OTHERS THEN

            ROLLBACK;

            P_RESULTADO := C_ERROR;
            P_MENSAJE   := SQLERRM;

    END CANCELAR_SOLICITUD;


    ------------------------------------------------------------------
    -- EJECUTAR SOLICITUD
    ------------------------------------------------------------------
    PROCEDURE EJECUTAR_SOLICITUD (
        P_SOLICITUD_ID     IN  NUMBER,
        P_USUARIO_EJECUTOR IN  VARCHAR2,
        P_DBLINK           IN  VARCHAR2,
        P_PASSWORD_USUARIO IN  VARCHAR2 DEFAULT NULL,

        P_RESULTADO        OUT VARCHAR2,
        P_MENSAJE          OUT VARCHAR2
    )
    IS

        L_USUARIO       VARCHAR2(255);
        L_OPERACION     VARCHAR2(50);
        L_ESTADO        VARCHAR2(30);

        L_PARAMETRO_1   VARCHAR2(255);
        L_PARAMETRO_2   VARCHAR2(255);
        L_PARAMETRO_3   VARCHAR2(255);
        L_PARAMETRO_4   VARCHAR2(255);

        L_RESULTADO     VARCHAR2(30);
        L_MENSAJE       VARCHAR2(4000);
        L_SQL           VARCHAR2(4000);

        L_OBJETO        VARCHAR2(255);
        L_DESTINATARIO  VARCHAR2(255);
        L_PRIVILEGIO    VARCHAR2(50);

        L_INICIO        TIMESTAMP;
        L_FIN           TIMESTAMP;
        L_TIEMPO_MS     NUMBER;

    BEGIN

        P_RESULTADO := NULL;
        P_MENSAJE   := NULL;

        L_USUARIO :=
            NORMALIZAR_USUARIO(P_USUARIO_EJECUTOR);


        --------------------------------------------------------------
        -- SOLO EJECUTOR / ADMIN
        --------------------------------------------------------------
        IF NOT ES_EJECUTOR(L_USUARIO) THEN

            P_RESULTADO := C_ERROR;
            P_MENSAJE :=
                'El usuario no tiene permisos para ejecutar solicitudes.';
            RETURN;

        END IF;


        --------------------------------------------------------------
        -- DBLINK OBLIGATORIO
        --------------------------------------------------------------
        IF P_DBLINK IS NULL
           OR TRIM(P_DBLINK) IS NULL
        THEN

            P_RESULTADO := C_ERROR;
            P_MENSAJE :=
                'Debe indicar el database link de destino.';
            RETURN;

        END IF;


        --------------------------------------------------------------
        -- LEER Y BLOQUEAR SOLICITUD
        --------------------------------------------------------------
        BEGIN

            SELECT
                TIPO_OPERACION,
                PARAMETRO_1,
                PARAMETRO_2,
                PARAMETRO_3,
                PARAMETRO_4,
                ESTADO
            INTO
                L_OPERACION,
                L_PARAMETRO_1,
                L_PARAMETRO_2,
                L_PARAMETRO_3,
                L_PARAMETRO_4,
                L_ESTADO
            FROM SOLICITUD
            WHERE SOLICITUD_ID = P_SOLICITUD_ID
            FOR UPDATE;

        EXCEPTION
            WHEN NO_DATA_FOUND THEN

                P_RESULTADO := C_ERROR;
                P_MENSAJE :=
                    'La solicitud no existe.';
                RETURN;
        END;


        --------------------------------------------------------------
        -- SOLO APROBADA
        --------------------------------------------------------------
        IF L_ESTADO <> 'APROBADA' THEN

            P_RESULTADO := C_ERROR;
            P_MENSAJE :=
                'Solo pueden ejecutarse solicitudes aprobadas.';
            RETURN;

        END IF;


        --------------------------------------------------------------
        -- PASSWORD SOLO PARA CREAR USUARIO
        --------------------------------------------------------------
        IF L_OPERACION = 'CREAR_USUARIO'
           AND (
               P_PASSWORD_USUARIO IS NULL
               OR TRIM(P_PASSWORD_USUARIO) IS NULL
           )
        THEN

            P_RESULTADO := C_ERROR;
            P_MENSAJE :=
                'Debe indicar la contraseña del nuevo usuario.';
            RETURN;

        END IF;


        --------------------------------------------------------------
        -- MARCAR EJECUTANDO
        --------------------------------------------------------------
        UPDATE SOLICITUD
           SET ESTADO                 = 'EJECUTANDO',
               USUARIO_EJECUTOR       = L_USUARIO,
               FECHA_INICIO_EJECUCION = SYSTIMESTAMP
         WHERE SOLICITUD_ID = P_SOLICITUD_ID;


        REGISTRAR_EVENTO(
            P_SOLICITUD_ID => P_SOLICITUD_ID,
            P_USUARIO_APEX => L_USUARIO,
            P_TIPO_EVENTO  => 'EJECUTANDO'
        );


        COMMIT;


        --------------------------------------------------------------
        -- INICIO MEDICIÓN
        --------------------------------------------------------------
        L_INICIO := SYSTIMESTAMP;


        --------------------------------------------------------------
        -- DESPACHADOR
        --------------------------------------------------------------
        CASE L_OPERACION


            WHEN 'CREAR_ROL' THEN

                ADMIN_REMOTA_PKG.CREAR_ROL(
                    P_DBLINK    => P_DBLINK,
                    P_ROL       => L_PARAMETRO_1,
                    P_RESULTADO => L_RESULTADO,
                    P_MENSAJE   => L_MENSAJE,
                    P_SQL       => L_SQL
                );

                L_OBJETO := L_PARAMETRO_1;


            WHEN 'ELIMINAR_ROL' THEN

                ADMIN_REMOTA_PKG.ELIMINAR_ROL(
                    P_DBLINK    => P_DBLINK,
                    P_ROL       => L_PARAMETRO_1,
                    P_RESULTADO => L_RESULTADO,
                    P_MENSAJE   => L_MENSAJE,
                    P_SQL       => L_SQL
                );

                L_OBJETO := L_PARAMETRO_1;


            WHEN 'CREAR_USUARIO' THEN

                ADMIN_REMOTA_PKG.CREAR_USUARIO(
                    P_DBLINK    => P_DBLINK,
                    P_USUARIO   => L_PARAMETRO_1,
                    P_PASSWORD  => P_PASSWORD_USUARIO,
                    P_RESULTADO => L_RESULTADO,
                    P_MENSAJE   => L_MENSAJE,
                    P_SQL       => L_SQL
                );

                L_OBJETO := L_PARAMETRO_1;


            WHEN 'ELIMINAR_USUARIO' THEN

                ADMIN_REMOTA_PKG.ELIMINAR_USUARIO(
                    P_DBLINK    => P_DBLINK,
                    P_USUARIO   => L_PARAMETRO_1,
                    P_RESULTADO => L_RESULTADO,
                    P_MENSAJE   => L_MENSAJE,
                    P_SQL       => L_SQL
                );

                L_OBJETO := L_PARAMETRO_1;


            WHEN 'BLOQUEAR_USUARIO' THEN

                ADMIN_REMOTA_PKG.BLOQUEAR_USUARIO(
                    P_DBLINK    => P_DBLINK,
                    P_USUARIO   => L_PARAMETRO_1,
                    P_RESULTADO => L_RESULTADO,
                    P_MENSAJE   => L_MENSAJE,
                    P_SQL       => L_SQL
                );

                L_OBJETO := L_PARAMETRO_1;


            WHEN 'DESBLOQUEAR_USUARIO' THEN

                ADMIN_REMOTA_PKG.DESBLOQUEAR_USUARIO(
                    P_DBLINK    => P_DBLINK,
                    P_USUARIO   => L_PARAMETRO_1,
                    P_RESULTADO => L_RESULTADO,
                    P_MENSAJE   => L_MENSAJE,
                    P_SQL       => L_SQL
                );

                L_OBJETO := L_PARAMETRO_1;


            WHEN 'ASIGNAR_ROL_USUARIO' THEN

                ADMIN_REMOTA_PKG.ASIGNAR_ROL_USUARIO(
                    P_DBLINK    => P_DBLINK,
                    P_ROL       => L_PARAMETRO_1,
                    P_USUARIO   => L_PARAMETRO_2,
                    P_RESULTADO => L_RESULTADO,
                    P_MENSAJE   => L_MENSAJE,
                    P_SQL       => L_SQL
                );

                L_OBJETO       := L_PARAMETRO_1;
                L_DESTINATARIO := L_PARAMETRO_2;


            WHEN 'REVOCAR_ROL_USUARIO' THEN

                ADMIN_REMOTA_PKG.REVOCAR_ROL_USUARIO(
                    P_DBLINK    => P_DBLINK,
                    P_ROL       => L_PARAMETRO_1,
                    P_USUARIO   => L_PARAMETRO_2,
                    P_RESULTADO => L_RESULTADO,
                    P_MENSAJE   => L_MENSAJE,
                    P_SQL       => L_SQL
                );

                L_OBJETO       := L_PARAMETRO_1;
                L_DESTINATARIO := L_PARAMETRO_2;


            WHEN 'ASIGNAR_ROL_ROL' THEN

                ADMIN_REMOTA_PKG.ASIGNAR_ROL_ROL(
                    P_DBLINK      => P_DBLINK,
                    P_ROL_ORIGEN  => L_PARAMETRO_1,
                    P_ROL_DESTINO => L_PARAMETRO_2,
                    P_RESULTADO   => L_RESULTADO,
                    P_MENSAJE     => L_MENSAJE,
                    P_SQL         => L_SQL
                );

                L_OBJETO       := L_PARAMETRO_1;
                L_DESTINATARIO := L_PARAMETRO_2;


            WHEN 'REVOCAR_ROL_ROL' THEN

                ADMIN_REMOTA_PKG.REVOCAR_ROL_ROL(
                    P_DBLINK      => P_DBLINK,
                    P_ROL_ORIGEN  => L_PARAMETRO_1,
                    P_ROL_DESTINO => L_PARAMETRO_2,
                    P_RESULTADO   => L_RESULTADO,
                    P_MENSAJE     => L_MENSAJE,
                    P_SQL         => L_SQL
                );

                L_OBJETO       := L_PARAMETRO_1;
                L_DESTINATARIO := L_PARAMETRO_2;


            WHEN 'CONCEDER_PRIVILEGIO_OBJETO' THEN

                ADMIN_REMOTA_PKG.CONCEDER_PRIVILEGIO_OBJETO(
                    P_DBLINK       => P_DBLINK,
                    P_PRIVILEGIO   => L_PARAMETRO_1,
                    P_OWNER        => L_PARAMETRO_2,
                    P_OBJETO       => L_PARAMETRO_3,
                    P_BENEFICIARIO => L_PARAMETRO_4,
                    P_RESULTADO    => L_RESULTADO,
                    P_MENSAJE      => L_MENSAJE,
                    P_SQL          => L_SQL
                );

                L_PRIVILEGIO :=
                    L_PARAMETRO_1;

                L_OBJETO :=
                    L_PARAMETRO_2
                    || '.'
                    || L_PARAMETRO_3;

                L_DESTINATARIO :=
                    L_PARAMETRO_4;


            WHEN 'REVOCAR_PRIVILEGIO_OBJETO' THEN

                ADMIN_REMOTA_PKG.REVOCAR_PRIVILEGIO_OBJETO(
                    P_DBLINK       => P_DBLINK,
                    P_PRIVILEGIO   => L_PARAMETRO_1,
                    P_OWNER        => L_PARAMETRO_2,
                    P_OBJETO       => L_PARAMETRO_3,
                    P_BENEFICIARIO => L_PARAMETRO_4,
                    P_RESULTADO    => L_RESULTADO,
                    P_MENSAJE      => L_MENSAJE,
                    P_SQL          => L_SQL
                );

                L_PRIVILEGIO :=
                    L_PARAMETRO_1;

                L_OBJETO :=
                    L_PARAMETRO_2
                    || '.'
                    || L_PARAMETRO_3;

                L_DESTINATARIO :=
                    L_PARAMETRO_4;


            ELSE

                L_RESULTADO := C_ERROR;
                L_MENSAJE :=
                    'Operación no reconocida.';
                L_SQL := NULL;

        END CASE;


        --------------------------------------------------------------
        -- FIN MEDICIÓN
        --------------------------------------------------------------
        L_FIN := SYSTIMESTAMP;


        L_TIEMPO_MS :=
              EXTRACT(DAY    FROM (L_FIN - L_INICIO)) * 86400000
            + EXTRACT(HOUR   FROM (L_FIN - L_INICIO)) * 3600000
            + EXTRACT(MINUTE FROM (L_FIN - L_INICIO)) * 60000
            + EXTRACT(SECOND FROM (L_FIN - L_INICIO)) * 1000;


        --------------------------------------------------------------
        -- AUDITORÍA
        --------------------------------------------------------------
        AUDITORIA_PKG.REGISTRAR(
            P_SOLICITUD_ID    => P_SOLICITUD_ID,
            P_USUARIO_APEX    => L_USUARIO,
            P_ROL_APLICACION  =>
                OBTENER_ROL_APLICACION(L_USUARIO),

            P_TIPO_OPERACION  => L_OPERACION,
            P_OBJETO_AFECTADO => L_OBJETO,
            P_DESTINATARIO    => L_DESTINATARIO,
            P_PRIVILEGIO      => L_PRIVILEGIO,

            P_ESTADO          => L_RESULTADO,
            P_MENSAJE         => L_MENSAJE,
            P_SQL             => L_SQL,
            P_TIEMPO_MS       => L_TIEMPO_MS
        );


        --------------------------------------------------------------
        -- RESULTADO FINAL
        --------------------------------------------------------------
        IF L_RESULTADO = C_SUCCESS THEN

            UPDATE SOLICITUD
               SET ESTADO              = 'EJECUTADA',
                   FECHA_FIN_EJECUCION  = SYSTIMESTAMP,
                   RESULTADO_EJECUCION  = C_SUCCESS,
                   MENSAJE_ERROR        = NULL
             WHERE SOLICITUD_ID = P_SOLICITUD_ID;


            REGISTRAR_EVENTO(
                P_SOLICITUD_ID  => P_SOLICITUD_ID,
                P_USUARIO_APEX  => L_USUARIO,
                P_TIPO_EVENTO   => 'EJECUTADA',
                P_OBSERVACIONES => L_MENSAJE
            );


            P_RESULTADO := C_SUCCESS;
            P_MENSAJE   := L_MENSAJE;

        ELSE

            UPDATE SOLICITUD
               SET ESTADO              = 'ERROR',
                   FECHA_FIN_EJECUCION  = SYSTIMESTAMP,
                   RESULTADO_EJECUCION  = C_ERROR,
                   MENSAJE_ERROR        =
                       SUBSTR(L_MENSAJE, 1, 4000)
             WHERE SOLICITUD_ID = P_SOLICITUD_ID;


            REGISTRAR_EVENTO(
                P_SOLICITUD_ID  => P_SOLICITUD_ID,
                P_USUARIO_APEX  => L_USUARIO,
                P_TIPO_EVENTO   => 'ERROR',
                P_OBSERVACIONES => L_MENSAJE
            );


            P_RESULTADO := C_ERROR;
            P_MENSAJE   := L_MENSAJE;

        END IF;


        COMMIT;


    EXCEPTION
        WHEN OTHERS THEN

            ROLLBACK;

            P_RESULTADO := C_ERROR;
            P_MENSAJE   := SQLERRM;

    END EJECUTAR_SOLICITUD;


END FLUJO_APROBACION_PKG;
/
