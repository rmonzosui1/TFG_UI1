# Administración Segura Oracle

Trabajo Fin de Grado orientado al diseño e implementación de una
aplicación para la administración controlada de bases de datos Oracle
mediante **Oracle APEX**, **PL/SQL**, **Oracle Autonomous Database** y
**Oracle Cloud Infrastructure (OCI)**.

La solución permite gestionar un conjunto delimitado de operaciones
administrativas sobre una base de datos Oracle remota, incorporando un
flujo de **solicitud, aprobación, ejecución y auditoría**.

## Arquitectura

El proyecto utiliza dos entornos Oracle Autonomous Database:

-   **ATP1APEX**: aloja Oracle APEX, las tablas de solicitudes y
    auditoría y la lógica PL/SQL encargada de coordinar el workflow.
-   **ATP2REMOTE**: representa la base de datos administrada remotamente
    y contiene el paquete encargado de ejecutar las operaciones
    administrativas.

La comunicación entre ambos entornos se realiza mediante un **Database
Link**.

Flujo general:

``` text
Usuario
  |
Oracle APEX
  |
SOLICITUD
  |
FLUJO_APROBACION_PKG
  |
ADMIN_REMOTA_PKG
  |
ATP2REMOTE_DBLINK
  |
ADMINISTRACION_ORACLE_PKG
  |
ATP2REMOTE
  |
AUDITORIA_EJECUCION
```

## Funcionalidades

La aplicación implementa las siguientes operaciones:

1.  Crear rol.
2.  Eliminar rol.
3.  Crear usuario.
4.  Eliminar usuario.
5.  Bloquear usuario.
6.  Desbloquear usuario.
7.  Asignar rol a usuario.
8.  Revocar rol de usuario.
9.  Asignar rol a rol.
10. Revocar rol de rol.
11. Conceder privilegios sobre objetos.
12. Revocar privilegios sobre objetos.

Además, incorpora:

-   registro de solicitudes;
-   consulta de solicitudes propias;
-   aprobación y rechazo;
-   ejecución de solicitudes autorizadas;
-   control de estados;
-   registro de auditoría;
-   consulta del detalle de las ejecuciones;
-   autorización de funcionalidades según el perfil de aplicación.

## Perfiles de aplicación

La aplicación utiliza cuatro perfiles funcionales:

-   **EXECUTOR**: registra operaciones y ejecuta solicitudes previamente
    autorizadas.
-   **APPROVER**: revisa, aprueba o rechaza solicitudes.
-   **AUDITOR**: consulta la información de auditoría.
-   **ADMIN_APEX**: perfil de administración de la aplicación.

Estos perfiles pertenecen a la aplicación y no deben confundirse con los
roles administrados en Oracle Database.

## Estructura del repositorio

``` text
.
├── apex/
│   └── f100.sql
│
└── database/
    ├── ATP1APEX/
    │   ├── ADMIN/
    │   │   ├── 01_Crear_Usuarios.sql
    │   │   └── 02_Enable_ORDS_Access_ATP1APEX.sql
    │   │
    │   └── APEX_SEC_SCHEMA/
    │       ├── 01_Create_credential_dblink.sql
    │       ├── 02_Crear_tablas.sql
    │       ├── 03_Carga_tablas_inicial.sql
    │       ├── ADMIN_REMOTA_PKG.sql
    │       ├── AUDITORIA_PKG.sql
    │       └── FLUJO_APROBACION_PKG.sql
    │
    └── ATP2REMOTE/
        ├── ADMIN/
        │   ├── 01_Crear_Usuarios.sql
        │   ├── 02_Enable_ORDS_Access_ATP2REMOTE.sql
        │   └── 03_Grants.sql
        │
        ├── ADMIN_ROLES/
        │   └── ADMINISTRACION_ORACLE_PKG.sql
        │
        └── REMOTE_OWNER/
            ├── 01_hr_create.sql
            ├── 02_hr_code.sql
            └── 03_hr_populate.sql
```

## Componentes principales

### Oracle APEX

`apex/f100.sql` contiene la exportación de la aplicación **100 -
Administración Segura Oracle**.

La aplicación utiliza `APEX_SEC_SCHEMA` como parsing schema e incluye
las páginas, procesos, validaciones, navegación, autenticación y
esquemas de autorización necesarios para la interfaz.

### ATP1APEX

`APEX_SEC_SCHEMA` contiene las estructuras y paquetes asociados a la
aplicación:

-   `SOLICITUD`: información de las solicitudes administrativas.
-   `SOLICITUD_EVENTO`: eventos asociados al ciclo de vida de las
    solicitudes.
-   `AUDITORIA_EJECUCION`: trazabilidad de las operaciones ejecutadas.
-   `USUARIO_APLICACION`: asociación entre usuarios APEX y perfiles
    funcionales.
-   `FLUJO_APROBACION_PKG`: gestión del workflow.
-   `ADMIN_REMOTA_PKG`: comunicación con la capa administrativa remota.
-   `AUDITORIA_PKG`: gestión de la auditoría.

### ATP2REMOTE

El esquema `ADMIN_ROLES` contiene `ADMINISTRACION_ORACLE_PKG`,
responsable de ejecutar las operaciones administrativas permitidas.

`DBLINK_USER` se utiliza como identidad técnica para la comunicación
desde ATP1APEX y dispone de permiso de ejecución sobre el paquete
administrativo.

`REMOTE_OWNER` proporciona objetos utilizados como entorno de pruebas
para determinadas operaciones sobre objetos de base de datos.

## Despliegue

> Los scripts de este repositorio son una referencia del entorno
> utilizado durante el desarrollo. Antes de ejecutarlos deben revisarse
> y adaptarse al entorno Oracle de destino.

Orden general de despliegue:

### 1. Preparar ATP2REMOTE

Ejecutar con los privilegios administrativos necesarios:

``` text
database/ATP2REMOTE/ADMIN/01_Crear_Usuarios.sql
database/ATP2REMOTE/ADMIN/02_Enable_ORDS_Access_ATP2REMOTE.sql
database/ATP2REMOTE/ADMIN/03_Grants.sql
```

Crear después el paquete administrativo:

``` text
database/ATP2REMOTE/ADMIN_ROLES/ADMINISTRACION_ORACLE_PKG.sql
```

Los scripts de `REMOTE_OWNER` permiten preparar los objetos utilizados
durante las pruebas.

### 2. Preparar ATP1APEX

Crear `APEX_SEC_SCHEMA`:

``` text
database/ATP1APEX/ADMIN/01_Crear_Usuarios.sql
database/ATP1APEX/ADMIN/02_Enable_ORDS_Access_ATP1APEX.sql
```

A continuación, desde `APEX_SEC_SCHEMA`, crear las estructuras y lógica
de aplicación:

``` text
02_Crear_tablas.sql
03_Carga_tablas_inicial.sql
ADMIN_REMOTA_PKG.sql
AUDITORIA_PKG.sql
FLUJO_APROBACION_PKG.sql
```

### 3. Configurar la comunicación remota

Adaptar y ejecutar:

``` text
database/ATP1APEX/APEX_SEC_SCHEMA/01_Create_credential_dblink.sql
```

Los valores de usuario, contraseña y parámetros de conexión deben
sustituirse por los correspondientes al entorno de destino.

### 4. Importar Oracle APEX

Importar:

``` text
apex/f100.sql
```

en un workspace compatible y asociado al parsing schema
`APEX_SEC_SCHEMA`.

## Seguridad

El repositorio **no debe contener credenciales reales**.

Los valores como:

``` text
<PASSWORD>
```

son marcadores y deben sustituirse únicamente en el entorno de
despliegue.


## Tecnologías utilizadas

-   Oracle Database
-   Oracle Autonomous Database
-   Oracle APEX
-   PL/SQL
-   Oracle Cloud Infrastructure
-   Database Links
-   Oracle REST Data Services (ORDS)
-   Git / GitHub Desktop