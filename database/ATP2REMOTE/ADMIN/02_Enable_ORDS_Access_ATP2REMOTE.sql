BEGIN
    ORDS_ADMIN.ENABLE_SCHEMA(
        p_enabled             => TRUE,
        p_schema              => 'ADMIN_ROLES',
        p_url_mapping_type    => 'BASE_PATH',
        p_url_mapping_pattern => 'admin_roles',
        p_auto_rest_auth      => TRUE
    );
    COMMIT;
END;
/

BEGIN
    ORDS_ADMIN.ENABLE_SCHEMA(
        p_enabled             => TRUE,
        p_schema              => 'DBLINK_USER',
        p_url_mapping_type    => 'BASE_PATH',
        p_url_mapping_pattern => 'dblink_user',
        p_auto_rest_auth      => TRUE
    );
    COMMIT;
END;
/

BEGIN
    ORDS_ADMIN.ENABLE_SCHEMA(
        p_enabled             => TRUE,
        p_schema              => 'REMOTE_OWNER',
        p_url_mapping_type    => 'BASE_PATH',
        p_url_mapping_pattern => 'remote_owner',
        p_auto_rest_auth      => TRUE
    );
    COMMIT;
END;
/