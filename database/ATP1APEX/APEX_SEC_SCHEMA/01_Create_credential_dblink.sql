-- Rollback dblink:

  BEGIN
    DBMS_CLOUD_ADMIN.DROP_DATABASE_LINK(
        db_link_name => 'ATP2REMOTE_DBLINK'
    );
END;
/

BEGIN
    DBMS_CLOUD.DROP_CREDENTIAL(
        credential_name => 'ATP2_DBLINK_CRED'
    );
END;
/

-- Crear credencial conectado como APEX_SEC_SCHEMA.

BEGIN
    DBMS_CLOUD.CREATE_CREDENTIAL(
        credential_name => 'ATP2_DBLINK_CRED',
        username        => 'DBLINK_USER',
        password        => '<PASSWORD>'
    );
END;
/

-- Crear database link

BEGIN
    DBMS_CLOUD_ADMIN.CREATE_DATABASE_LINK(
        db_link_name    => 'ATP2REMOTE_DBLINK',
        hostname        => 'adb.eu-madrid-1.oraclecloud.com',
        port            => 1521,
        service_name    => 'g3e6e6780a6513c_atp2remote_tp.adb.oraclecloud.com',
        credential_name => 'ATP2_DBLINK_CRED',
        directory_name  => NULL
    );
END;
/

