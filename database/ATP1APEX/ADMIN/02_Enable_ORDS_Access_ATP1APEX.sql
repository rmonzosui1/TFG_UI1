--ATP1APEX

BEGIN
    ORDS_ADMIN.ENABLE_SCHEMA(
        p_enabled             => TRUE,
        p_schema              => 'APEX_SEC_SCHEMA',
        p_url_mapping_type    => 'BASE_PATH',
        p_url_mapping_pattern => 'apex_sec_schema',
        p_auto_rest_auth      => TRUE
    );
    COMMIT;
END;
/

