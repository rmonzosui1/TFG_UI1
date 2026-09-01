prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.4'
,p_default_workspace_id=>9282565173746588
,p_default_application_id=>100
,p_default_id_offset=>0
,p_default_owner=>'APEX_SEC_SCHEMA'
);
end;
/
 
prompt APPLICATION 100 - Administración Segura Oracle
--
-- Application Export:
--   Application:     100
--   Name:            Administración Segura Oracle
--   Date and Time:   15:15 Tuesday September 1, 2026
--   Exported By:     TFG_ADMIN
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     22
--       Items:                   72
--       Validations:              2
--       Processes:               23
--       Regions:                 53
--       Buttons:                 31
--     Shared Components:
--       Logic:
--         Build Options:          1
--       Navigation:
--         Lists:                  2
--         Breadcrumbs:            1
--           Entries:              6
--       Security:
--         Authentication:         1
--         Authorization:          5
--       User Interface:
--         Themes:                 1
--         Templates:
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Included
--   Version:         26.1.4
--   Instance ID:     9158136452231542
--

prompt --application/delete_application
begin
wwv_flow_imp.remove_flow(wwv_flow.g_flow_id);
end;
/
prompt --application/create_application
begin
wwv_imp_workspace.create_flow(
 p_id=>wwv_flow.g_flow_id
,p_owner=>nvl(wwv_flow_application_install.get_schema,'APEX_SEC_SCHEMA')
,p_name=>nvl(wwv_flow_application_install.get_application_name,unistr('Administraci\00F3n Segura Oracle'))
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,unistr('ADMINISTRACI\00D3N-SEGURA-ORACLE'))
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'744EAA07262ECBEFE6D9B8B00E0AA79BE0C70BFA8B233E0604F6D0128F5EC63D'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(9288850252767604)
,p_application_tab_set=>1
,p_logo_type=>'T'
,p_logo_text=>unistr('Administraci\00F3n Segura Oracle')
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_authorize_batch_job=>'N'
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>unistr('Administraci\00F3n Segura Oracle')
,p_created_on=>wwv_flow_imp.dz('20260820174221Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260828103503Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461273174223
,p_version_scn=>'39310186462970'
,p_print_server_type=>'NATIVE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'N'
,p_pwa_is_push_enabled=>'N'
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(9289666794767615)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2469215554099805162
,p_nav_list_template_options=>'#DEFAULT#:t-TreeNav--styleA:js-navCollapsed--hidden'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(9290493785767680)
,p_nav_bar_list_template_id=>2849019392706229583
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9285069069767589)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
,p_created_on=>wwv_flow_imp.dz('20260820174221Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174221Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9284417918767579)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
,p_created_on=>wwv_flow_imp.dz('20260820174221Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174221Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9284702947767588)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
,p_created_on=>wwv_flow_imp.dz('20260820174221Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174221Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9285608959767590)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
,p_created_on=>wwv_flow_imp.dz('20260820174221Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174221Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9285925225767591)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
,p_created_on=>wwv_flow_imp.dz('20260820174221Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174221Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9285340133767590)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
,p_created_on=>wwv_flow_imp.dz('20260820174221Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174221Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9286204314767591)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
,p_created_on=>wwv_flow_imp.dz('20260820174221Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174221Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9286549864767592)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
,p_created_on=>wwv_flow_imp.dz('20260820174221Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174221Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9286895834767592)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
,p_created_on=>wwv_flow_imp.dz('20260820174221Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174221Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9287117700767593)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
,p_created_on=>wwv_flow_imp.dz('20260820174221Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174221Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9287416264767593)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG')).to_clob
,p_version_scn=>'SH256:tNGqNT-VaoKqWOwKbAdEqb6C0QO-GMcYRZJLXjScHMo'
,p_created_on=>wwv_flow_imp.dz('20260820174221Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174221Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9287710675767594)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
,p_created_on=>wwv_flow_imp.dz('20260820174221Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174221Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9288369995767595)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
,p_created_on=>wwv_flow_imp.dz('20260820174221Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174221Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9288023397767594)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
,p_created_on=>wwv_flow_imp.dz('20260820174221Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174221Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(9290493785767680)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:vnb1-G39r80BPE-5P2Enpuf0sMSVvBeNQDVbFiNwRto'
,p_created_on=>wwv_flow_imp.dz('20260820174222Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9302429599767764)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9303065862767766)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(9302429599767764)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9303535768767767)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(9302429599767764)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(9289666794767615)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:BCtI4ZpE3UJqJAKsg5rl0Zy8awiEzSK3IvFXxvadU-I'
,p_created_on=>wwv_flow_imp.dz('20260820174222Z')
,p_updated_on=>wwv_flow_imp.dz('20260828103503Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9573035926060934)
,p_list_item_display_sequence=>61
,p_list_item_link_text=>unistr('Asignaci\00F3n de roles')
,p_static_id=>unistr('asignaci\00F3n-de-roles')
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260821172522Z')
,p_updated_on=>wwv_flow_imp.dz('20260821173311Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9385130233310225)
,p_list_item_display_sequence=>32
,p_list_item_link_text=>'Asignar Rol Rol'
,p_static_id=>'asignar-rol-rol'
,p_list_item_link_target=>'f?p=&APP_ID.:32:&SESSION.::&DEBUG.:32:::'
,p_parent_list_item_id=>wwv_flow_imp.id(9573035926060934)
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'32'
,p_created_on=>wwv_flow_imp.dz('20260821115248Z')
,p_updated_on=>wwv_flow_imp.dz('20260828103412Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9370357811738823)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Asignar Rol Usuario'
,p_static_id=>'asignar-rol-usuario'
,p_list_item_link_target=>'f?p=&APP_ID.:30:&SESSION.::&DEBUG.:30:::'
,p_parent_list_item_id=>wwv_flow_imp.id(9573035926060934)
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'30'
,p_created_on=>wwv_flow_imp.dz('20260821101734Z')
,p_updated_on=>wwv_flow_imp.dz('20260828103327Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10049203410730628)
,p_list_item_display_sequence=>131
,p_list_item_link_text=>'Auditoria'
,p_static_id=>'auditoria'
,p_security_scheme=>wwv_flow_imp.id(9305859246861106)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260827083659Z')
,p_updated_on=>wwv_flow_imp.dz('20260827083659Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10043005680703833)
,p_list_item_display_sequence=>121
,p_list_item_link_text=>unistr('Auditor\00EDa de ejecuciones')
,p_static_id=>unistr('auditor\00EDa-de-ejecuciones')
,p_list_item_link_target=>'f?p=&APP_ID.:80:&SESSION.::&DEBUG.::::'
,p_parent_list_item_id=>wwv_flow_imp.id(10049203410730628)
,p_security_scheme=>wwv_flow_imp.id(9305859246861106)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'80'
,p_created_on=>wwv_flow_imp.dz('20260827083231Z')
,p_updated_on=>wwv_flow_imp.dz('20260827083755Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9359049818691985)
,p_list_item_display_sequence=>22
,p_list_item_link_text=>'Bloquear Usuario'
,p_static_id=>'bloquear-usuario'
,p_list_item_link_target=>'f?p=&APP_ID.:22:&SESSION.::&DEBUG.:22:::'
,p_parent_list_item_id=>wwv_flow_imp.id(9572737325058605)
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'22'
,p_created_on=>wwv_flow_imp.dz('20260821100945Z')
,p_updated_on=>wwv_flow_imp.dz('20260828103241Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9398575501486401)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Conceder Privilegio Objeto'
,p_static_id=>'conceder-privilegio-objeto'
,p_list_item_link_target=>'f?p=&APP_ID.:40:&SESSION.::&DEBUG.:40:::'
,p_parent_list_item_id=>wwv_flow_imp.id(9573341963063428)
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'40'
,p_created_on=>wwv_flow_imp.dz('20260821122209Z')
,p_updated_on=>wwv_flow_imp.dz('20260828103444Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9325150013665763)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Crear Rol'
,p_static_id=>'crear-rol'
,p_list_item_link_target=>'f?p=&APP_ID.:10:&SESSION.::&DEBUG.:10:::'
,p_parent_list_item_id=>wwv_flow_imp.id(9575629234102506)
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'10'
,p_created_on=>wwv_flow_imp.dz('20260821071843Z')
,p_updated_on=>wwv_flow_imp.dz('20260828103106Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9345422189611006)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Crear Usuario'
,p_static_id=>'crear-usuario'
,p_list_item_link_target=>'f?p=&APP_ID.:20:&SESSION.::&DEBUG.:20:::'
,p_parent_list_item_id=>wwv_flow_imp.id(9572737325058605)
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'20'
,p_created_on=>wwv_flow_imp.dz('20260821095616Z')
,p_updated_on=>wwv_flow_imp.dz('20260828103144Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9364700127712699)
,p_list_item_display_sequence=>23
,p_list_item_link_text=>'Desbloquear Usuario'
,p_static_id=>'desbloquear-usuario'
,p_list_item_link_target=>'f?p=&APP_ID.:23:&SESSION.::&DEBUG.:23:::'
,p_parent_list_item_id=>wwv_flow_imp.id(9572737325058605)
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'23'
,p_created_on=>wwv_flow_imp.dz('20260821101312Z')
,p_updated_on=>wwv_flow_imp.dz('20260828103309Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10020158162077869)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Ejecutar solicitudes'
,p_static_id=>'ejecutar-solicitudes'
,p_list_item_link_target=>'f?p=&APP_ID.:70:&SESSION.::&DEBUG.::::'
,p_parent_list_item_id=>wwv_flow_imp.id(10016472903615212)
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'70'
,p_created_on=>wwv_flow_imp.dz('20260826222811Z')
,p_updated_on=>wwv_flow_imp.dz('20260827092258Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9338896409570769)
,p_list_item_display_sequence=>11
,p_list_item_link_text=>'Eliminar Rol'
,p_static_id=>'eliminar-rol'
,p_list_item_link_target=>'f?p=&APP_ID.:11:&SESSION.::&DEBUG.:11:::'
,p_parent_list_item_id=>wwv_flow_imp.id(9575629234102506)
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'11'
,p_created_on=>wwv_flow_imp.dz('20260821094933Z')
,p_updated_on=>wwv_flow_imp.dz('20260828103127Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9353084615651206)
,p_list_item_display_sequence=>21
,p_list_item_link_text=>'Eliminar Usuario'
,p_static_id=>'eliminar-usuario'
,p_list_item_link_target=>'f?p=&APP_ID.:21:&SESSION.::&DEBUG.:21:::'
,p_parent_list_item_id=>wwv_flow_imp.id(9572737325058605)
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'21'
,p_created_on=>wwv_flow_imp.dz('20260821100258Z')
,p_updated_on=>wwv_flow_imp.dz('20260828103221Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9575629234102506)
,p_list_item_display_sequence=>81
,p_list_item_link_text=>unistr('Gesti\00F3n de roles')
,p_static_id=>unistr('gesti\00F3n-de-roles')
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260821173218Z')
,p_updated_on=>wwv_flow_imp.dz('20260821173357Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9572737325058605)
,p_list_item_display_sequence=>51
,p_list_item_link_text=>unistr('Gesti\00F3n de usuarios')
,p_static_id=>unistr('gesti\00F3n-de-usuarios')
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260821172459Z')
,p_updated_on=>wwv_flow_imp.dz('20260821172459Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9300992387767747)
,p_list_item_display_sequence=>1
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260821095950Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9959774524085082)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Mis solicitudes'
,p_static_id=>'mis-solicitudes'
,p_list_item_link_target=>'f?p=&APP_ID.:50:&SESSION.::&DEBUG.::::'
,p_parent_list_item_id=>wwv_flow_imp.id(10016472903615212)
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'50'
,p_created_on=>wwv_flow_imp.dz('20260826194244Z')
,p_updated_on=>wwv_flow_imp.dz('20260827092134Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9573341963063428)
,p_list_item_display_sequence=>71
,p_list_item_link_text=>'Privilegios sobre objetos'
,p_static_id=>'privilegios-sobre-objetos'
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260821172547Z')
,p_updated_on=>wwv_flow_imp.dz('20260821173333Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9565867638904042)
,p_list_item_display_sequence=>41
,p_list_item_link_text=>'Revocar Privilegio Objeto'
,p_static_id=>'revocar-privilegio-objeto'
,p_list_item_link_target=>'f?p=&APP_ID.:41:&SESSION.::&DEBUG.:41:::'
,p_parent_list_item_id=>wwv_flow_imp.id(9573341963063428)
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'41'
,p_created_on=>wwv_flow_imp.dz('20260821165913Z')
,p_updated_on=>wwv_flow_imp.dz('20260828103503Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9391727196407291)
,p_list_item_display_sequence=>33
,p_list_item_link_text=>'Revocar Rol Rol'
,p_static_id=>'revocar-rol-rol'
,p_list_item_link_target=>'f?p=&APP_ID.:33:&SESSION.::&DEBUG.:33:::'
,p_parent_list_item_id=>wwv_flow_imp.id(9573035926060934)
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'33'
,p_created_on=>wwv_flow_imp.dz('20260821120858Z')
,p_updated_on=>wwv_flow_imp.dz('20260828103430Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9378876722264901)
,p_list_item_display_sequence=>31
,p_list_item_link_text=>'Revocar Rol Usuario'
,p_static_id=>'revocar-rol-usuario'
,p_list_item_link_target=>'f?p=&APP_ID.:31:&SESSION.::&DEBUG.:31:::'
,p_parent_list_item_id=>wwv_flow_imp.id(9573035926060934)
,p_security_scheme=>wwv_flow_imp.id(9305075961854769)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'31'
,p_created_on=>wwv_flow_imp.dz('20260821114515Z')
,p_updated_on=>wwv_flow_imp.dz('20260828103354Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10016472903615212)
,p_list_item_display_sequence=>111
,p_list_item_link_text=>'Solicitudes'
,p_static_id=>'solicitudes'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260826211105Z')
,p_updated_on=>wwv_flow_imp.dz('20260826211105Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9984010258187696)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Solicitudes Pendientes'
,p_static_id=>'solicitudes-pendientes'
,p_list_item_link_target=>'f?p=&APP_ID.:60:&SESSION.::&DEBUG.::::'
,p_parent_list_item_id=>wwv_flow_imp.id(10016472903615212)
,p_security_scheme=>wwv_flow_imp.id(9305424670858281)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'60'
,p_created_on=>wwv_flow_imp.dz('20260826195950Z')
,p_updated_on=>wwv_flow_imp.dz('20260827092308Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B800001000494441547801EC5D69901C4576FEB2FA9EBB7B4EA1D58146F7B106246B41D28C84D6DADD1FBB38C2C71A87C30BC19A70B07638D611B671802CCDC8981F3896';
wwv_flow_imp.g_varchar2_table(2) := '801F8BF7C22B20C2110444609615B180043A5612B02009DDA0D585AE9134D3736AA6A7AFDAF7B27B248DD4DD3353553DDD5D951DF5AAB2B232DF7BF9BD4F99595539250DEAA710308180229009F05455401148B1C014028A40A6E05395158114074C21A0';
wwv_flow_imp.g_varchar2_table(3) := '08640A3E5559114871C01402860964CAAAAA6C1B0414816C13CAC2344411A830B8DBC6AA22906D425998862802150677DB585504B24D280BD31045A0C2E06E1BAB934FA0714077F5DF56565E695BD3D4F39F6B9BBB37ADFAA3AEA75A5774B5AF5E176E5F';
wwv_flow_imp.g_varchar2_table(4) := 'FD1D2708B795DBCC6D670C180BC6641CD04D7A91821248D7213ADBD6CCEF6C6F7DA8B3BDE50522C7275DEDAD51ADDCD5E712C94B8964FCF7495D3B80047603FABB3AF45F3941B8ADDC666E3B63C05830268C0D63D4D9D6FA63891961A7138693CE9A9B0C';
wwv_flow_imp.g_varchar2_table(5) := '6A37A5F39EEC7FBAA5FE6A5BEB03E1B696FFEADAD4F25E78536BB710C96302D82C201E23722C05E021515B66043C8C9110F88160CC083BC65062D9DEFA1491EB3BBD6DF7853257CD4FAE961FB5B76BE57F29C331ACD0041ED7857802BAF8132A554DA236';
wwv_flow_imp.g_varchar2_table(6) := '73085433963AF02491EBF1045C2B186B732AC75F3BEF04D27FBAD4D3D5BEFA51FA97725C40FC3FB9B682446DF94160A52EB4B7C29B561FEB6A6FFD3E639F1F3337B4E695409D4FAD9DDADD51B197C6F49F91C9B9246A9B1404F47964E617E18EF23D3C6D';
wwv_flow_imp.g_varchar2_table(7) := 'A074DEB6BC11A8ABAD65A148C43FA26E95E735796B80529C138165346DD8DBB569E5A29CA54C5CCC0B81C21BD7AC82107BC8AFA924166D4A8D110404443374D7EEEE4D2DAB8DD41FAB8EE504E29E47D792EF9061354126108A64AB4EEAE2ED7CF4449612';
wwv_flow_imp.g_varchar2_table(8) := 'E862DBD232EA795E23D0CA48D4565C08944177BF2A6364A15F9612C827CA5F20DF1692A8AD2811D017A5636499779611A87353CBC3E4D543246A2B6E041E4AC7CA122F2D21D0B967EF0B085D3C6B89474A49DE11A058FDC8AAA1CC1202950FB8B9E709E6';
wwv_flow_imp.g_varchar2_table(9) := 'BDE5CA80550884FC5AD9F7AC50669A40FCD85CD7B51F5AE14C9E7428B51910D075F14FBA0E91E1D284B2B40995CE5038DCBEE69BF4A4999F7C66B8AAB28A188105A9D899F3D034812092AAF7311783C2D5B62076A60874BA6D8D9F5ABF8E446DA589C03A';
wwv_flow_imp.g_varchar2_table(10) := 'BE0132E3BA29025500F79271533AA8BEDA0A8780E6EFF37DCD8C7953C1776949269019FBAA6E8111301B435304822E7BA00243A0CC9B42C0640C0D13886F0175609529E78BBCB213DCA3189A1A450C13E86AFB9A4602B896446DA58D4063DFD35F371C47';
wwv_flow_imp.g_varchar2_table(11) := 'C3047269C2B0D1D2C6DB7EDEC7E2C926A3AD324C201D49B564C328EA4556CF4C2C15818A2C988570A72004D2842B5088C62A9BD623E0D1E136AAD5780F1457439851D08BAD5E4273798CFA6498409A06D5036543BDC4F275139D81610225856E98B5A582';
wwv_flow_imp.g_varchar2_table(12) := '6F477F142CA5E2AF513FCD740686094415E3461D2E857A5F7647709908C4C2E952F0B9103E120F0A61B6B86D9E0947D03D1447B0A1490AA7CF10A18ADBEBC278A708740BEEA7BA86D01B89A32A1842F33DABA4548542E825429D0E0FDD525A9D2A02DDC4';
wwv_flow_imp.g_varchar2_table(13) := '81733D11F40F27505E598D397FBC0642734999B36C0D2AAAABD1174980CBDC54C5F14945A03405AE0C44111E8C2350518979F7DE0FCD7DE31E81D37397DF4FD72A6499CE6BB1742D755004220EF4D19075A92F0A7F5919E6DFBB162E8F8F72476F9C37FF';
wwv_flow_imp.g_varchar2_table(14) := '6B6BE10B0470A17758F654A34B5871567A3A1C4FA07852C7591ABA0081B9CB5AE1F6F22A5D64FCB97D012AB30AD004F8CE2C417533167450A6E309C444482681E9F316C257513D66E8FD95214C6F9E0F26DE9792786356B175014713283C18934351394D';
wwv_flow_imp.g_varchar2_table(15) := '9A1B9BC7FF099D86D98BE544BB8F26D53D7477666B868CD138C712887B900B7DC3801068BEFB3E0002E3FD09A1A5EA505D9E0F25747DBC556D57CEB104E257143C74CD98B7785C43D7AD91E7E16EFADC857228E3A7D5B75E77CAB92309148927D145B7E2';
wwv_flow_imp.g_varchar2_table(16) := '5E9F1FE5C13A0CF6741A928A603D3C5E2FAE0EC4104D38B3177224812EF2D0455D44743882A37B3FC0913DDB0CC9D10FB723168D9226E0525AA73C99FC5DC12C3A8E40DCFBF4D3E43738AD198BFEF4514B24386D1678321D73602FE438028D3C45BE73ED';
wwv_flow_imp.g_varchar2_table(17) := '83A8FFFAF72C9199F7FF95EC01BAE8AE4E261CB4731481F8B91FDFBA6B6E372A9758F7D1D2AA25FCEAC30D45209BFFCBE91E8A81EFB8A7DDB31AC26BDD824A414FA8BF72570BE23484F19B7C9BC338AA79DAA8339B9F8C04B761E9BA9C2DD523D77075EB';
wwv_flow_imp.g_varchar2_table(18) := '669C7C69BD144E735EAE4A8D4BF9BFFE805C0A92AB9CDDAE3986403C7C0D0C27E02BAF40F9829559E318EB38858F9FFE1B1CF9D58B38F7E90E299CE6BCD8E5D359EB952F6A85A7AC1C3C41CF5AC886171C43A0FEE1786AF85A9EA3F7492670F4A5360C0F';
wwv_flow_imp.g_varchar2_table(19) := 'F462C1BABFC4F2EFAFC7F2479E9469CE3BF6721B4065B2F160FAB2B5F2C1E2603491AD48D1E59B75C83104E2DE87C1AABF273B81864E1F40F785D398B9B415D533E6D34B77014DD3649AF3C2E74E2172F630B2FD46740F28026583A874F387E8E9337BEF';
wwv_flow_imp.g_varchar2_table(20) := '9BB1840F1965E8E249995F166C94C79B778160833C1DBA942A234F6ED9F9A6A55EC80EC592B75CB1EFA9637AA0482C017F654DCE487A2A535F2A4E446F5FFB9C8C46645D7745761DC2E38597E641FCB0521676C0CE1104E237EF09EA140235B5C8F52B9B';
wwv_flow_imp.g_varchar2_table(21) := 'BE585EBE7CE2A09C2FC913DAE974EFDFF1C56710F4C2BE2C470F464511A8AEC530F5764E7933E60802714053C1ADE343567185A660E1B71F06CF750EBEFE635CD8F36B9CDFFD160EBEFE02BACF9FC6A2071E85ABBA3E6B7DBE50462F58896F70CA6B0D47';
wwv_flow_imp.g_varchar2_table(22) := '1028C911A5E8FAC7E881A8081AD63D82257FFE030C5FEBC3B9A3FB71FED8014AF763C95FFC03EAD6FE2D17C929BEAA542FE794E5AE8E20100F5F1C755F65880FB985C6A9DAD57F8DD6673FC0CA273663E5FA57D0F2CC6F50DBFA2040D730C6CF5795B2C1';
wwv_flow_imp.g_varchar2_table(23) := 'C3E618454BFB72DA7B471068A407F256E71EC2D2985C3F789A9AE1699809E1F65ECF1B2BE14BDB50041A0BA912BCAEF312C47CFB2D52FF2679E29D6F53C5A03FD5DA62F0248F3E0821A4F6685F973CE67317EDED94EAB5B44D7962E39D2308E44AF107C3';
wwv_flow_imp.g_varchar2_table(24) := 'FDE1BC8732D29B22A94B4B1BCDBBC5C21A700481DC6906457A52BD433E218FF4A56CB81581F209F3E4EAE645EF6C71A477E074BE64A83B4520FE5BFB7CD92826BDB6EF81CE7647E47A65067D301D5C4E8F47864EEE43E4D4BEF114BD5E66B0E78A4CF31A';
wwv_flow_imp.g_varchar2_table(25) := '69B62D4F6CBC9B38814A080CFE501407B2E18E69A86DBA831E08F621D17B75DC2D38FCCA5338F4CAD3E32E9FE8E9406C68087553A6A29E6CB26DBB7F98CA9604E2F750FC31285E81C8C49971D77D08364C9544B8F6FB4FE4713C3B9D9E604FE4D67FE08B';
wwv_flow_imp.g_varchar2_table(26) := 'DF49B5358D5331936CB26DFE301513997D92176DB6B32581CE8487E4C7A0420D4D987537AF3E14A8AC9F2243173EFEB13CE663D7752C45A0AA7A26AB90B6F933794C64BB0E67B623D0E581A8244F4D5D0366DDD302A41FECF1A7592AAA6B70E9F08718F5';
wwv_flow_imp.g_varchar2_table(27) := 'AA1D16FDE821E5A5C37B51591384CB937E724DB6F93379D5A15AF9893C3B4EAC6D45205EC8C57FF3EE0D04D0BC7415716774F3820D53681E3480E8C52F2C62CD0D35C3E78F21361C41B0F18E1B9994129A0BB397AD86D71F909F0CB6DB5AA1D10853834B';
wwv_flow_imp.g_varchar2_table(28) := '75A3E90AE43041938D3977AF40A68FAF57D5A782DB979EAB58D9D6119D5575A9A1F266DD9ADB83E6BB96CB8E8F7D24176FBE5CD269DB10E85A3421177255D684505653874CBFB29A5AB83C1E7CB9F76D6B87B1640267F76C91BA79415926DB15A126F010';
wwv_flow_imp.g_varchar2_table(29) := '1A892561A745F79348A04CB05A97379C5EB35155976BC197C01D339BD1D7710EFD07B75966BCEFC07B18E8ECC0D4597373EAACAA6D90D74716B8C99312DFD98640D1785286A232BDF85D9E64D8D5DFB9002EB70B27B6FCAF35BD108D9D27B6BC08EED9EA';
wwv_flow_imp.g_varchar2_table(30) := '67CCCB60F146566528456E3B7D0AC636044AA427165E7FEEFF07CFE5F662DAEC85B2171A38BCFD46740DA6FA3FDB86FEAB1D983E6721349AEBE452E30D94CBCB765A2B641B02514720838371BC04AF9B39171EAF0F277FB3D95C2F44464FBCFD22BC7E3F';
wwv_flow_imp.g_varchar2_table(31) := '6AA7E71EBE52CED96F6F1B024D2434427363DADC85E83E770AD78EEE9A48D55165070E6DA79EEC3CE95A0CA139124A38B3D54483D0B4D9B2E738FADA73480EF651CEC4367DA81F47A8AE3F5086E0D45913AB6CA3D29A5DDA2244BA25E9B950FA2CFB414F';
wwv_flow_imp.g_varchar2_table(32) := 'C247F3A56BE1AB38F1F286890D6534747DFECBF518EA0DC313F053DD44763B36BF520A049A5808468894A3563C1AC1F1BD5BD1DF13068F3C978E7E8ACE0F5EC95163F4A52B5B7F898EE3FB64DDFE7058EA629DA34B39E3CC3604A24E615C118BD270756C';
wwv_flow_imp.g_varchar2_table(33) := '373DB7E9ED45B0CC8D050DE5F0BA040EBFF90B44CE7C36A60E5E1F74F4D79BE1A13A0BA92EEB18205DAC3336D83F667DBB15B00D81AE0F61392234D8D389C3449EC8D0209AAABC985EE3072F3D9D11F2D330A463FF4F9F40A2F7CA750DBC9C832E5C3F4F';
wwv_flow_imp.g_varchar2_table(34) := '745FC2FE9F3F49593AEE0C05E0D284D4C1BA58E721D23D945E137DBD92CD13B621D05871EABB721E47F67E80442C8E19413F1A2BD26FCCA96299C785A64A2FBD68EDC3C7CF3C828E2DFF83ABDB5E467C781031FE5A19A539EFE3FFFE3B2A33802944BE80';
wwv_flow_imp.g_varchar2_table(35) := 'E70674AC6B3AE94CC46264E37DB02D52EB88ED060A25DEDC5C4358E7D9CFF1F927BBA1892466D705501370DFD6DA46225003C9707F2F8EBFF37F38F2E6CFE5EA425E61C869CE1B1EE8832C7713F94614054927EB16484A5B5D67AD7FE33F62AB988EB621';
wwv_flow_imp.g_varchar2_table(36) := '50B621ECC2B17D387DE4809CB3CCAD2B43B9D79515FF2944A0C54DE59264CD44341EA25838CDE4E06BDC536553C0BAE7900D37CD8F4E1DD98F8B643B5B59BBE4DB8640D70392BE8D4FC4A238B56F272E9E3E011E6EE6D697C1E71EBBB94C18264205118D';
wwv_flow_imp.g_varchar2_table(37) := '49C9C269CEE36BD7ED6449F8C9C63CB2C5362F90EDD3FB7621118F66295DFAD963235A226D1C19C20EEE7A07BF7BFB55EC7BEF0D74755C92775AB257A009EF6435C54DB666534FC4436567C745EC7BF70DE9D3A15DEF4E960B9366C73604AAF06928F7B9';
wwv_flow_imp.g_varchar2_table(38) := 'A454FA5DA82DF7A0B93620EF92B817318268B5DF0D162375894372B23E8B7C605F2AD3BE491FA97733A2B318EB1826503221068BA941C18007B36B0352668502F84AB50F151434333EB20E16333A9838AC838934E25F3070FB24DE8C0DB3759349DCFE4D';
wwv_flow_imp.g_varchar2_table(39) := 'BF712A354C20E1D68A8A40E36CAF2A96010133B1344CA0A49E30CCDA0C6D50590544C04C2C0D134840F540B0C94F9888A52210D44F148240F164CCBE43189CF533134B133D905B4DA26DC23301E3B1344CA02F2FF677117E1112B595360291742C0DB5C2';
wwv_flow_imp.g_varchar2_table(40) := '308196FDECD318BD35F8C8905555A96810E018722C8D3A6498406C5000E6FF2E06EA574804CCC6D0148192BAA60854C8E85B60DB6C0C35333E0C001F527D350F22104A748BA46368D87D5304BAB36D3B93E74DC3D66D57B1E41AF4663A86861D37452069';
wwv_flow_imp.g_varchar2_table(41) := '35A93D278F6A577A0858103BCD6CAB6BDBB7F330A6EEC6CC0239F9F53F4AC7CE9465D30462EB42E8AA1762204A48AC8A9925040A265DAF1376E749D4561A085C48C7CCB4B7961048B46D8FEBD0FFD1B4374AC1A42020201EE3985961CC1202B123751B77';
wwv_flow_imp.g_varchar2_table(42) := 'F1DDD8F39C5652D4083C1FDAB8E32DAB3CB48C40EC50A8E9DABFD231F5B1644AA86DDC084C79CDFBA200000245494441544A419AF76C4FC7C8327B961248FCFDA7314DD7BE4BDEF590A8ADB810B81C73791FE41859E996A50462C7826DDBCF68026B297D';
wwv_flow_imp.g_varchar2_table(43) := '86446D4581807E5613C96F363EB9EDB2D5EE584E207630B861E77E8FC7B30C42DFCAE74A0A8880C0FB1E8F776970C36FC7FEF4880137F34220F6A3EA896D5DA1F94DDFD275FC84CF951404811F85E6377E8363912FEB7923103B2CBEFB5AA2AE6DE76334';
wwv_flow_imp.g_varchar2_table(44) := '797B8CCEEDFBF7BDD4B822DB78B9F183B51B77FE0BC7209FBEE59540238E8736ECFA89EE72CF82101B29EF1C89DAF283003FCC6D23ACE710795ECD8F89D15A2785406CB26EFDFB176A37ECD8145AD078A70EF16794F70E894EA23613085055FE44F65B02';
wwv_flow_imp.g_varchar2_table(45) := 'FAB709DB99449C76C69AF227659B34028DB486BBD4BA8D3BDEA0867E4BF8BC414DC76ABAF6439297480E91C449D4961901C6E690D0F132DDA0FCB326F435497F2258B771E703A18DBBB630B699ABE52F77D20974735342FFBEB537D8B6732791E9799287';
wwv_flow_imp.g_varchar2_table(46) := '49BE4AE2495E4B5425746D8A4B73CFD644F22EB8B01210DFA047F00F3841B8ADDC666E3B63C05830268C0DC957436D3B1FAADDB0EBB9E0865D3BEA1FDFDD8F02FE0A4AA06CEDAE7F66777F43DBF68E9AFF78FF64906E3F6BD7EFDC53BB71C77B217A04EF';
wwv_flow_imp.g_varchar2_table(47) := '04E1B6729BB9ED8C0163C19864C3AB90F94549A04202A26C4F0C0145A089E1A54ADF828022D02D80A8D38921A0083431BCEC53DAA29628025904A453D528023935F216B55B11C822209DAA4611C8A991B7A8DD8A401601E954358A404E8DBC45ED5604B2';
wwv_flow_imp.g_varchar2_table(48) := '0848E7A819DD5245A0D178A8B30922A0083441C054F1D108FC010000FFFF98057A0A000000064944415403007301BD8A922CB4E00000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(9291879516767696)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20260820174222Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174222Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C0700001000494441547801EC5D7B6C1CC779FFEE8E77BC3BF2F8129F478A2F9B2229599465C5926CD749DCB46891224DE106458B16FDA3F9A34D50F48FB640DDA448EB36';
wwv_flow_imp.g_varchar2_table(2) := '08FA4F1BC0A911B4458AB4095C3BB65B18B18DDA4EFC96154B961B8B94645AD483A2A817DFCF3BDEF18E996FF67676EE788FDDE3DE71F7F62338BBDFCC7CF3CD37BF99DFEEECECE3DC738F7F7A8B0261E0D431E006FA23041C8C0011C0C19D4F4D072002';
wwv_flow_imp.g_varchar2_table(3) := 'D028703402440047773F35DEC104A0CE2704680A4463C0E108D019C0E103C0E9CD2702387D0438BCFD4400870F00A7379F08E0C411406D160810010414243811012280137B9DDA2C102002082848702202440027F63AB559204004105090E0040432DB48';
wwv_flow_imp.g_varchar2_table(4) := '04C84484E28E428008E0A8EEA6C666224004C84484E28E428008E0A8EEA6C666224004C84484E28E42C041047054BF526375224004D00914A95526024480CAEC576A954E0488003A8122B5CA4480085099FD4AADD2890011402750B65623E773224004C8';
wwv_flow_imp.g_varchar2_table(5) := '090D653801012280137A99DA98130122404E6828C3090810019CD0CBD4C69C08100172424319958040A13610010A2144F9158D0011A0A2BB971A5708012240218428BFA21120025474F752E30A214004288410E5573402154C808AEE376A9C490810014C';
wwv_flow_imp.g_varchar2_table(6) := '0292CCD8130122803DFB8DBC3609012280494092197B224004B067BF91D7262140043009484B99216774234004D00D152956220244804AEC556A936E048800BAA122C54A4480085089BD4A6DD28D0011403754A46807048CFA4804308A9849FAB1C4164C';
wwv_flow_imp.g_varchar2_table(7) := 'CC457840D924B364C620024400838099A1BEB199848BB3EBB0B691E001654C33C336D930860011C0185E3BD68EF2C11F814D7606508DA13C311B01CC53D3685F1E048800E5C199D7B21E4FF0237F22B9C5E381600D60C0C8264BC33341249EC428853221';
wwv_flow_imp.g_varchar2_table(8) := '40042813D06BB1045C6247F9646A7CFBD9E01F7AE0570003CAE806E64DCCADC33AD3C53885D223504104283D58C5D6B0CA06344E71D8419E9B08D4D6C2301BFC55D57EC08032A661A64282082061304EA1B40810014A8B2FE0C5ED95F988A825180A89C1';
wwv_flow_imp.g_varchar2_table(9) := 'AF266692608BCD90B04C2C913A5DA88AB4371D012280E9906A06136C245F664B9D7854C7545F200043C73F071E6F3546D302A60D1DFB1CF8FC7E9E8E631FCBA20D9E409B922040042809AC00EC200E57E6A3104BADF678BC55B0FFD8235907BFEA023F13';
wwv_flow_imp.g_varchar2_table(10) := '709D2A9EB4B1B90557990D1EA14D4910200294045680EB8B51BEC6CFCDBB5D307CF433E00D867834DFC657530743F77F065C6EA56B56D9BD82E9A58D7C45286F07082828EFC00015DD8EC0CC5A1CE6D73745C6E07D0F42A0BE59C40B09C18666D877F801';
wwv_flow_imp.g_varchar2_table(11) := '50FF6699BDB9F5B81ADDBEA794A2112002140D5DF682B88E7F433A62F7ED3F0475AD5DD995F3A4D6B57541EFD088D0B8CE6CA26D914082290810014C815131C2AE79E1EA82B6E2B3A73D0CCDBD4350EC5F4BFF303477742AC5D945C5E44214B00E2581B6';
wwv_flow_imp.g_varchar2_table(12) := '662040043003C5948D1BCB1B106317AE18C5D59CDE91E328EE28F41C3C06B87A8446363693706B85AE07100BB30211C02424F16617CED55573FB8E3C04EE2AAF1A2D7A8F36060E3F28CADF598DC37A3C21E224EC0C0122C0CEF0E3A571AD1EA7273CC236';
wwv_flow_imp.g_varchar2_table(13) := 'DD83070C5DF4B22279FF830DCDB077409B4A615D341502FEB7D30D1160A708B2F2B84C894F743211F04E6F5BFF01144D0DED778F80FAB8044EB3A6D974CBD40A1C6A8C08B0C38E8FC493B0202D79F68F1C0370B9C0F43F66B3FFE05161768E2D8D4659DD';
wwv_flow_imp.g_varchar2_table(14) := '228184A210200214059B56E8FA525444DABBFBD8D4678F889B2D041B5BA0B5AB4798BD4117C4028B62052240B1C8B1724BD14D588F290FACE1A30EE1C17B596A69FFBB86EF05AC0B6B598926E8A95104620781085024786C591E6E4AF3F05E3E307D455A';
wwv_flow_imp.g_varchar2_table(15) := 'D35FCCE3F5B31B64874401BCFE1011120C23606302186EABA905E6D7E3B0915AF347C397CE7E00A75F7EA62CE1D2E819AC9207BC06598C688F5DF044DAE8468008A01B2A4D115F6CB9B51CD3127659C21B70BBEC826DAB270214D17578F4C777788B285A';
wwv_flow_imp.g_varchar2_table(16) := '9222F1C416D059A03868890045E036B3A61DFD8F7CF96FE1B34FBCB32BE1C81F7D43782FFB24124928880011A02044E90A2B1B09F1BC4F756D1D840E3E92AE50C65868E497A13A54CF6BC4D528BC1EE011DAE8468008A01B2A4571563AFADFF5C86F03B8';
wwv_flow_imp.g_varchar2_table(17) := '3D4A4639B76A5DACEEFE4F7F518D019D050414BA0522806EA8006289242CB3B5775EC4E586E6071FE5E26E6E9A8F3302305FD007BC0E50BF3984710A8511200214C64868CCAE696F65757FEAB3E0AE691079BB2578EA5B61EFE15FE2D5E30372F4E61887';
wwv_flow_imp.g_varchar2_table(18) := '42F78608A01B2A800569BD3DFCF0EE1FFD55D7C30FB3A9582A82678194483B1D0810017480842A7881A93EF1196868067FAF763716F3F586C4F22CDC7CF14918FFD73F87F7BFFE051E50C634CCD36B47D60BDC751F04420D3C89FB89372A788C36851020';
wwv_flow_imp.g_varchar2_table(19) := '0214422895BF1CD5EEB6860F3D944A35B65BBB7002DEFFD61FC0F8AB4FC3CD73A721B2B2C803CA988679A863CCAAA2DD71487B69069F5152522B6F6B768B88003A115DDED008D0346CFC55C7F9779F85D3DF7D0C62EB6B396BC43CD45938F17C4E9D5C19';
wwv_flow_imp.g_varchar2_table(20) := 'B24F325973E953BA82001140C121EF16EFFAE23A3B2AB93C6E080EDC8FA2EE10BF7D05C69E7F52E8EFE91980435FF84338F6E5BFE101654C53154699EEE6EC3535AA6B5F337014C0E502FCC36F09E10531CA14F2234004C88F0FCF958FA8ED4347C095E5';
wwv_flow_imp.g_varchar2_table(21) := 'D3865C31DB26998073DFFF062413CA7BBC9DFBEF83815FFD5D08B4F5B0F1EAE201E5BB595A98E5A189E4661C2EFCE7E3C00A61545770F96BA06D9F725D829700AB31ED8C05F497130122404E68B40CF94BCD2D07B40F56691AB9A5E8B531589CBECA157C';
wwv_flow_imp.g_varchar2_table(22) := 'C11AE87AE0F35CCEDCB85802E679990E13616EF213884D8FA3A83BB4DEA3F9B69A7A4F417761872A120174747C645379E905556B7A8CBDEF1B9BBF89C57868EE1B02970B873A8F6EDBB8595E73EFA048DF98BF21643D426DEF41A116A52F47082CF20936';
wwv_flow_imp.g_varchar2_table(23) := '2240BE6694364F7EF7D6D7D667A8B2F8EAA2D0F7076B859C4BF0D78444567C795EC87A046F6BAF50A39F5B1250E415880079E101D860477FF582B2A6A9055CBE408112E9D981D66E91105D5B15722E21BAB622B2FC525991984770074210A86BE21AF8E5';
wwv_flow_imp.g_varchar2_table(24) := '08D56F9E409BAC081001B2C2A225CA47D2FA70BF96A153AAEEB85B68CE5E1D87AD3CA332C9F266AF7E2CF4FD1D0342D62BD4776967A8C8A672E1ADB7AC13F58800057A5D9EFE84C2DAE02A504C64E3B33A9DA99B54B1F555B87EF265919729605E7C7D9D';
wwv_flow_imp.g_varchar2_table(25) := '27778E1C07779DF12F4C843A341F65DFB951DA6C438008B00D92F404F90C106CD7E6D8E95AF963FD5FFA4BF0F8AAB9D2F4F90FE1E26B4F43E4F6243F1BE0511FE58BAFFD37DC6079A884BAFDBFF357281A0E35ED1201D8F4CDB0018715200214E870F9F1';
wwv_flow_imp.g_varchar2_table(26) := '625F7D4B01EDECD91E56EE9E47BF2A32E7262FC2473FFE2F78FF7BDF84532CA03C373921F20F7EE94FC153D72CE26040F2D56BE5F0069E81A28E54250214E876FCEEA7AAE2AEAE5145C3FBC6071F85FBBFF28F80F7027215C6BCA34CA7E1F86FE5522998';
wwv_flow_imp.g_varchar2_table(27) := 'EE6637C4542599BC6A1AEDD3112002A4E3B12D867755D544777550158BDAD70C3F04C7BEF64318FCB5DF838E03F703BE5219A86FE2F2D0AFFF3E1C677941A65394F154218F4FF331A1DDBE48E5D22E1301224026221971F9282A1F5D33D47447716AD3F1';
wwv_flow_imp.g_varchar2_table(28) := '1B5F85C13FFE6778E05B2FC1B17F7881CBED9FFF1376D1AB4D5F741BCC50C44722D424F9ECA5A6D13E1D0122403A1EDB627891AA26BAA5A3AB9A66B5BD7C9692C96B353FADE20F11A0404FC8D308F9E85AA0D8AE65BBA4695A255C04971A4822402184E5';
wwv_flow_imp.g_varchar2_table(29) := '477792D6BFB1E4029768117EBF544448C88A0011202B2C5AA20C507243B949A5E55A4F927D746B5CB09EA316F148EE5F8BB8642D37DC2E6D146DC5AC4F802D89A4B2EFD642D53ADE10010AF4855B422819B53E01921BDA2B971E89BC059AE9D86CA97B1D';
wwv_flow_imp.g_varchar2_table(30) := '8B41DE8657B9B53340D20667808444802A8FE67BDE463A38D3C204B046AFC804D85C31F67CFE6EB440F6D12B9177377CB1439D448002BDB4252DA544E78CBDA155C07449B2651FE946586188890079309A5ADC00FC1AB4AA1299995645CBEE651FF137C4';
wwv_flow_imp.g_varchar2_table(31) := 'B00D9675D6028E11017274C2B5C528E00F61C8D96BB3D62740A68FD8062281DC8BE93211201D0F1E9B62835FFEED5F9EC836ABB7AFB3AD39FFC9E53938F7C4577840D91CAB002BB7A7B69942125C5FDAD8964E090044808C5180837F5EFAE1EB96CE6EA1';
wwv_flow_imp.g_varchar2_table(32) := 'B132AB7DE1412416292C9E7D1D6626C6784039CDCC0E226BF333A2B4ECFBDC5A1C8804021A211001041400CAB447FBA0546B570FF41E3A0EF57BB4A734E3372E4A258A17131B11515896456211426C5A7B9FB8614F2BF71DDBA09A4212601BD538EDE90C';
wwv_flow_imp.g_varchar2_table(33) := '20C6000E0C79DAD3DEDD073D23C759BE0BEA9BB437C1562EFF9CA559F37FE592E65B5D33FAECE26DC0B6A81E631BB1AD6ADCE97B3A03B011800302070613F97F47EFDDB0F79EA35CC64D4D230E2694001626B441A6A458673B2FF9562BF98C6D211264EF';
wwv_flow_imp.g_varchar2_table(34) := '27C71300E7C5F2E0EFECDF075DFB8FA4A1159406D3AD0B1FA4E55926C26E58DC19FF30E58E0B820DE95F94401284FBB44FB4609BB1EDA9028EDD399A0033AB31C079B1DAFB7B0786203C74588D8ABDDB5305B5F5CA0F50C423EB10BF7559E4594588DFBA';
wwv_flow_imp.g_varchar2_table(35) := '04F188725D116A680497BB6A9B6B9DC3470009AE6660DB67A41FFD53D377735FEEBADDE5AED02AF5E1179F6F2CC7843B7B0786A17D40F9BAB2489484A6D60E115BFAF8A490AD222C5DD07C6A6A0BE7740B09DE7997F6FDD11B4BB1B49B7D390B56688623';
wwv_flow_imp.g_varchar2_table(36) := '0980AF395E637779D53E6DEFEE65837F448D66DD3774F488F4E9D3AF09D92AC2E4C997842B8D9DBD42CE268407EF85B62E4D6772210AF2CBFFD9CA546A9A230930C3D6C4D5F7656BEBEBD905EFB182FD5B5D5B0FC1501DD75B98BA049B06BFDCCC0B9668';
wwv_flow_imp.g_varchar2_table(37) := '8353B295DBCA5D6A9CAA79A54FA3E4AAB27BE4186B8FF2215EC462D6A153214712609611401D185D83F98FFCAA1EEE5B3AB5B3C0FC99FFC3244B84F98F7E2AFC907D14893984BD52DBF1A09043ADA2931D4780B55802D45F7BF4F9FD106ACE3D5FCEECF9';
wwv_flow_imp.g_varchar2_table(38) := 'C68E6E9174E59D1700D8CA8B48D82D219980AB275E14B5CB5335919843A86BED025F20C07311937507FEA6808508C0FBA1E49BA5A876A7B785DDE93552A137500BB8C28265228BF3B03AF6168ABB1A5646DF04F4059DA86BDA0355D5CA80C6B89ED0DCD1';
wwv_flow_imp.g_varchar2_table(39) := '25D496221A3622B1C205C71140FDB13BECD7C6B6BDB83314DA7AB4B5F4C9379E3154B614CA577FF29430DBD6ADF926120B083206EB71E77D4ACE71048827B54EF687EA0B0C8FEDD90DE15EF055FB79063ECC16BF39C1E5DDD86C4C9DE7BF258675E354A6';
wwv_flow_imp.g_varchar2_table(40) := '21DC83A2A12063104F486FFF18B2625F65C71120267572B69B4585BAD2E57283BC8E3EFDC6D3858A942CFFC65BCF0ADB5DFD434C76B160EC5FC660533A3818B3625F6DC711004C38C83575DD059E2AE54EEBE4A9D76073CEBCF704F40EA5CD996B30795A';
wwv_flow_imp.g_varchar2_table(41) := '59FDF1FABCD0B4B75F6FD1343D97F4D90BF92B78694A151C711E014CE84C779517C27D03DCD2163B6A5E79E15FB85CF4A6888213CFFD9358850AF70D667DF4A108B38E2B420428B2CB5BFB86018FBC587CFAE727207AE52314CB122213A7E1D605E5C1B7';
wwv_flow_imp.g_varchar2_table(42) := '2A76F46FE91D2C4BBD95580911A0C85EC5B340F790F6ECD0F873DF1647E4224DEA2BC6EE3DA6D236A4000006C7494441548C3FAF9D717AF71F069747998EE933405A32024400190D83325E0BA8F705F0F188E50F5F3168C1B8FAD2072FC3E2B4F2342A3E';
wwv_flow_imp.g_varchar2_table(43) := 'F6D058C40FF719AFB5724B100176D8B7BDF77C4A5838F7DC13905C5B1271B385E4CA3C9CFF9F2785D9BE11EDA51D9148822104880086E0DAAEECAF6B027C9A147336D656E0D253DF44B124E1931F3E0E58071A6FEFEE037FA811455B87DD769E0860420F';
wwv_flow_imp.g_varchar2_table(44) := '54F9FCC2CAF4E8CF60E9B4F66C8EC8D8A1B078F27FC5852F9AF25657E38EC20E112002EC00C02D76413A79F667707D42FB1A039A3BFBCCB721316FDE2754F03EC3D967BF83A64598BAF83160DDE8834824C130024400C3902905929B719838F506DCB93E';
wwv_flow_imp.g_varchar2_table(45) := 'A924B0AD7A4F29118BC1D8F7FE1AB6E2DA1B672CBBA8FFAD580446FFED31C0FAD0805A07CA58F7C4A937451EA65130860011C0185E5C3B1E5D83F3EFBD0A8B73DA47A89A825ED8DF5A03DED427C917A62EC1E5A7FE9EEB17BD616798891FFC1D2CDD5448';
wwv_flow_imp.g_varchar2_table(46) := '86B687591D58976A7371EE0EF7057D52D368AF1F0122807EACB866646916CEBDFB0A445657791C37E1FA6AD8DB500D1EB70B7A9BFCE04A3D923375E62D987DFD07A85254B8F393EFC3F447EF89B2681B3FD78E75619D6A06FA823E4597ADFFF976D567AB';
wwv_flow_imp.g_varchar2_table(47) := 'EC779100568140BF1FCBB7A760ECBD37201E8BF34238D0FBD8806FA9F1F2386E825E0F84EBAA51E461EC857F87F58BA7B86C64B376E1049CFFF17F88221D753E40DB6A02D68975A30F98863E8D9DF829A08F18A7A00F0122803E9CE0F6A573307E861D8D';
wwv_flow_imp.g_varchar2_table(48) := 'B794C7A9F1D757F63507A1CEBFFD2E6C738D17EAD574368D39F59DBF80F9779F85E4EA42C1DA70AD7FFE9D1FC1E9EF3E2674EBFC1E68ADF589B82A60DD03CC07F405D3B6986FE8E39DCBE7314A4107026E1D3A8E56C14175954D43AE8D8F091CFC5E370C';
wwv_flow_imp.g_varchar2_table(49) := 'B60401F7223143E86EAC16D7039875F6474FC0DB5FFB4D78F3CF1EE6E11C3B33603A0694D5F4B7BFFE4590577CBCEC9AA2A7D18F6A594380F98244947D99FC7834B542A490356B414AE4081001380CD93709B68A73F1FDD761665AFBE4381E8DF95197CD';
wwv_flow_imp.g_varchar2_table(50) := 'F7B3975252DD6C6E827A415FF110D7F83C8036D0966235FB1649827AA16A8F50C01522F45D5D3D121924A421507CEFA499A9BC482CB20AE74FBC024BF373A2712DB55EE86B0A803B75912B327208EAC00CB3F97B884D63D4A94A0E759E8C3A48322C7377';
wwv_flow_imp.g_varchar2_table(51) := '7320ED2CC215726CD0A7FE3D01C0E997AA82BE9F67AB5571D616358DF6E9081001D2F1E0B1F58519187BF75588AEA77E16950DF82EB6CA13962E6EB9A2CE4D0B9BBFF733E21C68AB8143E15A38C4425B489BD3A3ACA6A30E920CCBE8349FA6D6C956A4D0';
wwv_flow_imp.g_varchar2_table(52) := '573511578846595B70F54A4DA3BD86001140C3824BB393E370EEE4EB90882B2B3DFCC8CA06EF9EA097E7DB6183BEE2D9007D477FB12D636C8568EEDA2718A52021400460606CAC2EC2DCD445187DF345B8724EFBFC399FC2B08B5D796ECDD46DF18F3E0F';
wwv_flow_imp.g_varchar2_table(53) := '30DFB10DAAC397C7FE1FC6DE7E89B57502B0CD6ABA93F78E26C0E9979F010C67DF7E052E8F7EC8A63C6B622CE0C5EB3E3680FC55F685087DC736605BD486E194E8F2E819C03663DB31A8794EDCDBB7778BEC2DB63893B7241E31BBD9B2E300AEAFAB7388';
wwv_flow_imp.g_varchar2_table(54) := 'BC258ACB944DCB7271D67297AA62C6B12D7823AD50DB0BE5E7AEC5BE398E2380FC1C8DDA6DB8968EAB27F8A8C17E76A1DA18A852B34AB6AFABAE025CF141C2D5A937CD4A561BF01B6943AD41C095AC105B2EC57A21E32F1B36192A3B8E5ACD80E308D0C5';
wwv_flow_imp.g_varchar2_table(55) := '5649D41517758FD3045C3D11776FCBD04B78E30A577C9070FEAAF27483CFE3E68F69E00532D6ABB65FDD23366568BAA5AA280FF2966A3239430868081001342C48722002440007763A3559438008A061419203112823011C882E35D9F20810012CDF45E4';
wwv_flow_imp.g_varchar2_table(56) := '602911200294125DB26D7904880096EF2272B0940810014A892ED9B63C024480727411D5615904880096ED1A72AC1C081001CA8132D5615904880096ED1A72AC1C081001CA8132D5615904880096ED9ACA70CCEAAD200258BD87C8BF922240042829BC64';
wwv_flow_imp.g_varchar2_table(57) := 'DCEA081001ACDE43E45F4911200294145E326E7504880056EF21F2AFA40894900025F59B8C1302A620400430054632625704880076ED39F2DB14048800A6C04846EC8A0011C0AE3D477E9B820011C01418338C50D4360810016CD355E468291020029402';
wwv_flow_imp.g_varchar2_table(58) := '55B2691B048800B6E92A72B4140810014A812AD9B40D024400DB74953D1CB59B974400BBF518F96B2A02440053E124637643800860B71E237F4D458008602A9C64CC6E081001ECD663E4AFA90898480053FD2263844059102002940566AAC4AA081001AC';
wwv_flow_imp.g_varchar2_table(59) := 'DA33E45759102002940566AAC4AA081001ACDA33E45759102002980133D9B02D024400DB761D396E060244003350241BB645800860DBAE23C7CD40800860068A64C3B60810016CDB75D670DCEE5EFC020000FFFF2BF4870E00000006494441540300FB1C';
wwv_flow_imp.g_varchar2_table(60) := '543973EBB0840000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(9292135016767705)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A86600001000494441547801EC7D09741CD775E5FBD58D1D20806E8004091224418AABB848A4B55804482D93B172666CC79E716691656532494E9693F84CEC789C91800629';
wwv_flow_imp.g_varchar2_table(2) := '4F94C5899DC4D97C12599675E21C2F926C25B244C90241529629CBA4487191B881AB286207B103DD95F7AA514B37BA8146B3EA5775D7EB53BFEB6FF5FE7BF7FD7FFBD7AFA515E00F23C008F816012600DFBA9E0D6704009800B81730023E468009C0C7CE';
wwv_flow_imp.g_varchar2_table(3) := '67D3FD8D0059CF0440287060047C8A0013804F1DCF66330284001300A1C08111F029024C003E753C9BED6F0474EB9900742478CF08F8100126001F3A9D4D660474049800742478CF08F8100126001F3A9D4DF6370256EB9900AC68709C11F019024C003E';
wwv_flow_imp.g_varchar2_table(4) := '73389BCB0858116002B0A2C17146C067083001F8CCE16CAEBF1148B69E092019114E33023E428009C047CE66531981640498009211E13423E0230498007CE46C36D5DF08A4B29E0920152A9CC708F8040126009F389ACD64045221C004900A15CE63047C';
wwv_flow_imp.g_varchar2_table(5) := '820013804F1CCD66FA1B8174D63301A44386F319011F20C00490E464F52F1F2CEA8BECAABA1ED955D7F378F3B2FE3DCD2B07F634DFD21369DAD0DBDAB4B92BD2747BD7EE1DDB38781003F40DF9887C453E23DF910FC997E453F26D92BB7D9FF42501F4EF';
wwv_flow_imp.g_varchar2_table(6) := 'B96F55776BF327B0A3B4F5B6353FD7D3D67C18C3150C6A6FDFF0584CC4FA0222F63E44E1623406E7A662F01E08715C55C4DB8A106F29AAF2330E1EC4007D433E02F415F98C7C07E843F225F9947C4B3EC640BE3EACF93ED2D4467DA13FB2A3D18F6CE00B';
wwv_flow_imp.g_varchar2_table(7) := '0240F6DFDAD3D6F4183A7E1F86A1686CEA8C50E07BD8515A54808FA1E3B762588281377F2040BEDEAAF95E8816EA0B51A19CA5BED1DDD6DCDEBDBBF9D1BEDD3BB6E40B14B3D9919704A0463616F6B636FF62775BD3DFF4B4355F44F63F0C207603403386';
wwv_flow_imp.g_varchar2_table(8) := '320CBC3102A9102813003B850A7B62AA7204FBCE390C5FE96E6BBA9FFA54AA03723D2FAF0800CFF556F7B6EDFCFFBD227C4E55E05F0588DF44072DC3C01B23900D022BF1A0DFC37EF40AF5A9DE48D397A88F615EDE6C394F00E890F29EDDCDFFABA7AD69';
wwv_flow_imp.g_varchar2_table(9) := '3F9EEB9D5641FD227AA71E036F8C809D08D4AB42FC21F5B19EB6E68EEEDD4D8F50DFB3B3013764E5340174B7EDFCA58050DF0015FE1140EC00FE300272106812AA783228D4F69EB6A6FF28A7C9EC5A99EBA89C2480AEC8AE5DC8C23F11A07E1F40DD3897';
wwv_flow_imp.g_varchar2_table(10) := '915CCE08388100CE36B701881F515FA43E0939F8C92902A029574F64E73F2B22F61A627D1706DE18012F207017F5C9EEC8CEA7A98F7A41A14C75C81902E889347F3820626F8350FF5BA6C6713D4640260242A80F29227A846E1293D9EECDB495130480D7';
wwv_flow_imp.g_varchar2_table(11) := '651F0601F4ABEFCB9B356EC6C17CAC5C04F08AC12A45555ED7FAACDCA667B4964986A709405541D0A517A1C253684C2106DE18815C40A090FA2CCE5AF7785D59CF1200DD78D1BBA7F9BB74E9C5EB20B27E8C404A04043CDA1B697E8AFA72CA720F647A92';
wwv_flow_imp.g_varchar2_table(12) := '00D4C8AE608F52F33D50E1131EC088556004B2464015F0709F12FE0EF5E9AC853878A02709A05744BF2954F53F3968378B6604A42180A7B21FED01F549690D0240A66D798E00BADB9A9F0010FF1DF8C308E41102748520DEB7BD6594A708A06777D36705';
wwv_flow_imp.g_varchar2_table(13) := 'C017BC05116BC308D88300F56DEAE3F648B3478A6708A07777D33DA08A2FDB63164B61043C8A802AFEACB77597676E5BF70401D02A692C7EA9CF13FA78B4EBB05AF981400094D893D4E79D32673E7295F95476AA6E8F08EF16205639259FE532025E4240';
wwv_flow_imp.g_varchar2_table(14) := '05584D7DDE0B3AB94E00BD915DB70A80CF79010CD68111908500F5F9DEDDCD9B64B597AE1DD7090044EC71542E80813746C04F08044005D7EF147495007A22CD1FC6E910BD93CF4F8E675B19010D01EAFB762F086A82E7F1E52A0180803F9D87AE5C9511';
wwv_flow_imp.g_varchar2_table(15) := 'C83B04628A360376CD2ED708A03BD2F471B4FAC3187863047C8B00AE05ECEC89ECFA885B00B8460020C467DD329ADB6504BC84802A62FFD72D7D5C2180BEC7EF5B2E407B45B75B7673BB8C806710A0B1D0BFA799DE407C533A6573B02B04108B4EFD0A2A';
wwv_flow_imp.g_varchar2_table(16) := '8B76E3376F8C002320A231F88C1B3048270055051CF8EA236E18CB6D32021E46E0E1F8D890ABA17402E88DECBA13402C07FE30028C80158195F1B161CD723E2E9D00542546ABFFCE5BC62D3002B9868012CBFA6A40B6A64A27000142BA91D982C3C73102';
wwv_flow_imp.g_varchar2_table(17) := '9211903E36A4124057EB3D4B00D4CD9241E5E618815C41E08EDE271EA894A9AC54021001E517D0388181374680119889808089F10767663B9723970054C1FFE6E39C2F59721E20A0AA62D77CCDB899FA52090015DD8A8137468011488F80D431228D00D4';
wwv_flow_imp.g_varchar2_table(18) := '08505B7CFE9FDEF15CC20810029BA6C70AC51D0F34281D6F841AE8875D34F84B28CE81116004D22250DA03BBD6A42DB5B9401A01A84A94CFFF6D761E8BCB4F0414259AF169C0CD22208F005421CDA89B05858F6704DC44202671AC48230004740506DE18';
wwv_flow_imp.g_varchar2_table(19) := '0146600E047050AE9BA38A6DC5D8966DB2E61024EAE6A8C0C58C00238008A820A4FD584A24009509009DCB1B23303702998D95B9E5CC5D430A0144E29700C373ABC335180146001108A9F131835167372904F0DB23F794A119410CBC31028CC0DC0814BC';
wwv_flow_imp.g_varchar2_table(20) := '0FDB8AE7AE76F335A41040B0B480DFFB7FF3BE62093E42A0042A0A65982B870060428A313200E3361801190804E7183376E9208500948200CF00ECF218CBF10502B2C68C14021853059FFFFBA2DBB2917621206BCC482100654AE119805D3D83E5F80201';
wwv_flow_imp.g_varchar2_table(21) := '5963460A01880013802F7A2D1B691B02B38D19DB1A41415208200053BC0888607B6D8BC654A0E035BD581F00253A2165D62C8500C6D9A39E43A07F740A4E7C30AC8581B129CFE9E777852624CD9AA51080DF9DE935FB69F05FE81F039C0068A1B36F0C98';
wwv_flow_imp.g_varchar2_table(22) := '04BCE62539FA3001C8C1D933AD68831F073CA81695304E244065965C8E7A1001BB556202B01B510FCBEB1D99840B34F8A7752C292D030A5A124980CAFA4627B5247FF9030126007FF8197A70F05FEA3757638A71F0AFBBFB015877F7FD2609201617FBC6';
wwv_flow_imp.g_varchar2_table(23) := 'A10FEB6294371F20C004E00327770F4FC265CBE02F292F87F538F88345C5102C2A899300E6E9505CC4BA345BD0D3BCCF5F049800F2D7B79A6583B8C27F65C0FCE52FADA83006BF5601BF8804D6D34CC04202345BA063B198378F20E0841A4C004EA0EA11';
wwv_flow_imp.g_varchar2_table(24) := '99239351A0C53D5D1D1AFCEBEE7A000205457A96B10F14142331DC0FA5150B8C3C3A76743266A439927F083001E49F4F358B26A32A9CEB19031517F728A3B8A414D6DD751F0EFEF4F7641109ACBBEB5E282C8E3F8A4EC79EEB1D8529BA5E484238E41D02';
wwv_flow_imp.g_varchar2_table(25) := '4C0079E752C06BFB2A9CED1905FD2EBF4030006BEFDC85833F3EB067335923813B76811288DF8836854442B2980366432D77CB980072D7772935A71FFCF3BD63303EA54FDD05ACDDDE0C85A51529EBA7CA2C2AAF84B5DBEEC1228101600C4F032EF48D6A';
wwv_flow_imp.g_varchar2_table(26) := '71FE720701A75A6502700A5997E45EC505BFA1F1A8D1FAAACDDBA02CB4D048671A29AF590C8D9B6E33AA0F8E45E1FD417331D128E0484E23C00490D3EE4B54FE060E7CBAE4A7E7D635AC84D0D2557A72DEFBF0B25B60E1D2E5C671D787266168C22417A3';
wwv_flow_imp.g_varchar2_table(27) := '8023398B001340CEBA2E51715AA8BB68BDCB0F2FE92DDDB02DB15216A9865B3F9470A310DD2D18A5D5C12C64F121DE438009C07B3EC94A231AFC440274B0501458B3BD0984125FC8A3BC6C03C9B8056529289364D0A2A0F5A622CAE3E02C024E4A670270';
wwv_flow_imp.g_varchar2_table(28) := '125D49B27B862781A6FF7A738D1B6FC7453FF37ABE9E9FED9E1605576C34FFDA911E1AEA1BE54788B3C5D34BC7310178C91B59E832118DC115CBE25C78D162082DCBFEBC3F9D0AB41E10AE5B62145F1E188309BC446864702427116002C849B7994AD339';
wwv_flow_imp.g_varchar2_table(29) := 'B97E4A1E080661F9E6BBCC429B63CB37DD09D406898DE155C68BFD6314E590C3083001E4B0F3681A3E32812371DA8615EBB742A020FD9D7ED3D5B2DE91ECE5EB371BC70FE35587C1313E1530007120E2B4482600A71176483EFDEA5FB34CFDCB2BAB1C99';
wwv_flow_imp.g_varchar2_table(30) := 'FA27AB1F5EB63AE17981AB161D92EB72DAFB08300178DF472935A4E7FBADE7E02B37DF91B29EFD99021A2D6D8D4FA9FCFE00FB4196269109401AD4F63514C39FFF6B37CCBBF2E8869FE28A6AFB1A984352496518162D5D61D47AFFC684F1D09191C9919C';
wwv_flow_imp.g_varchar2_table(31) := '4080092027DC94A824DD91878BFF46E6D0403F9C7EB35D6A18BED16FB44F4F1E76F35B840C3CEC8AC890C3042003651BDBA027FCBA862612240E0DF4417FD7075203918E55890F70464233136B1EC7BD8F001380F77D94A0E1751CFC5E7C34976624D6E7';
wwv_flow_imp.g_varchar2_table(32) := '101294E68467116002F0AC6B522BD633625E76ABDF7C376CFCD8AFB91AEA3799F71D3001A4F69997739900BCEC9D24DDE86DBD740AA0650B5C8DFFD41F40EDFD0FBB1A1A3FF57900D405F0436B017C5F000261C3264B0413802CA46D68A76BD87C67FFB2';
wwv_flow_imp.g_varchar2_table(33) := 'AD3B20B0A0C606A937272250B910EAB77CD810C2B300038A9C883001E4849B004626A2607D41E792E64F7A46F3A54D9F3074A18792C68DB71119D91CF128024C001E754CB25AD6CB6C158BEAA1A4F1F6E42AAEA54B567F08CA6BEA8CF6ADBA1A991CF124';
wwv_flow_imp.g_varchar2_table(34) := '024C009E744BA25274DEDF6759FC5B75DF2F837EDE0D5EF8E01A40E3FD9F3234E9E57B020C2CB289C83C86094026DA59B635386EBE862B58540C95DB3E92A5A4C4C3A6BA2E0085C4DCEC52D5DB7E110285F1FF1BA02705E954203B497C944C04980064A2';
wwv_flow_imp.g_varchar2_table(35) := '9D655BD695F5A55B9B401496642909A0FF27CFC291271E82F6DF6B82037B1ED202C58FFCF1A7B1ECB9ACE58AE232A8DF6C2E065A75CE5A281FE838028AE32D7003378DC0E0B879ED3FBCE1EEACE4A9136370FE5B1138F2CF7F0EFD572F00D0FBC3754918';
wwv_flow_imp.g_varchar2_table(36) := 'EFBFD289655FD6EAA89389771AEAD5E6DAD76C3475B3EA3CD7715CEE1E024C00EE619F51CBC3B8FA4F536ABD72D99AEC9EFA3BFEB5DF850B875ED5C5A4DD539D135FFB9DB4E5B31594AFBDD3289E98522DFF4D606473640E0464173301C8467C9EED59A7';
wwv_flow_imp.g_varchar2_table(37) := 'D2352BD7835256394F0900D7F7FE13749F3F691C57BB6A236CFDD82370E7AF3EAA058AD7ACDA6094779D3B095DAF7CC348671A51CA43106AB8C5A83E6859BB303239E2290498003CE58E99CA5807D1A24DE639F6CC9AA97326AE9E86132F3C65142EBBBD';
wwv_flow_imp.g_varchar2_table(38) := '191AEFFD0414D72E0321841628BEEADE4F0295E9158FBFF0244C5E3BA72733DE2FDA64390DE0B705658C9B5B159900DC423E8376E935DFF4B75C7AD5CAB5F39FFE5F3BF03D3CDF8FBF36ACB27E052CB9AD19842ED0B2A73C2A5BB064FA397F3CEFB876F0';
wwv_flow_imp.g_varchar2_table(39) := 'FB961A9945ABD699CF0658FFA128B3A3B9966C04980064233E8FF6AC77FE8150A070E9FA791C1DAF3A78C5FC15AF5BB3058410F18214DF420858BC768B513278E5AC11CF3452443AA2AE7AFD31BE2B508762CEBD1B159800DC403DC336C726CDEBFFD54B';
wwv_flow_imp.g_varchar2_table(40) := '57028E5E98EFA7FFAA4900255573FF47A0B5CEC0D5F3F36D0E201084CABA65C671092466E472C42B08285E5184F59889C0A8E5D7B37249E3CC0A19E49456D71AB532796187F56FBF8A17848C63E713A95AB6DAA86E25312393239E418009C033AE98A988';
wwv_flow_imp.g_varchar2_table(41) := 'F5D7B33C4B02A86E586B081EBC72C688A78B0C5E3E6D1485969BC71A991944CA179B64C5A7001900E66215260017C19FAB69EB53752575780A30D70129CA2B969A97E52E1E7D03A6C64652D48A674D8D0EC325AC134F01542CCB8E004A179BBA5A494C97';
wwv_flow_imp.g_varchar2_table(42) := 'CBFB9908B895C304E016F273B44BBF9CAA6A562A5A38BD3A6F6665140B6DFB081494966975123C1B5A000010004944415463E363707AEFB761727426094CE2E07F0FCB6213F1B70D17955540F5B607B5E3E6FB55B4C824007A494826A71EF36D83EBDB83';
wwv_flow_imp.g_varchar2_table(43) := '0013803D38DA2E65825EB267911A0C2DB1A4328F2A1561D8FC3FFEC03860E0832BF0D6335F86CE033F84EB277FA685CEFD3FC4BC3F87C1EB578D7A5B3EF36856371D9180C08285B433C2F89485C98C5C8E78010126002F7821850E7819DEC8D59EB2C34B';
wwv_flow_imp.g_varchar2_table(44) := '7446C63C23159BEF8335FFE197138EBA76EA089C3BF8A216AEBD7B24A16CDD839F86D275F3BFE94817220A0AF5A8B6B72E2C6A19FCE5190498003CE38A4445ACD3E6E2F29BFFABEF25FFF977E0AECF7E154AAAD2AFECD31503AA53F7E0AFC3CD7E4AAAC2';
wwv_flow_imp.g_varchar2_table(45) := 'A07F625E7C8DB1AE9C07F66EAAC004E026FAB3B41DB5CC9A0B4B2B66A999795171E3ED70C7179F81EDBFB607367EF457A161FBBDB0FCCE0760E3C7FE376CFFF5C7E1435F7C1AA84EE612D3D72C2C29370AE985264682239E428009C053EE3095B1FE6A16';
wwv_flow_imp.g_varchar2_table(46) := '66F10090292931267060966FDA05B50F3C028D0FEF8695FFB3156AEFFF0C94DFBA13E899FEC4DAD9A78A2CB3162B99652F918F74020126002750B541A6F514A0B0CC9E19800D6A652CA2C0326BE11940C6B049AFC804201DF2CC1AB4FE6A5A07536647BB';
wwv_flow_imp.g_varchar2_table(47) := '5FCBAA332F02A6F787DB254C006E7B2093F66FE20A4026E29DA8A3040286585E0334A0F05C8409C0732E892BA488F89EBE67BB7B8FCABD18E8C6225D2FAB2D7A1EEFBD8100138037FC30430B214C06A05B746754F0788695B4148B2D1E57DB77EA310178';
wwv_flow_imp.g_varchar2_table(48) := 'D4E50173FCC3E4D8B047B54CAFD6E4C8905168B5C5C8E40878010226002F7821850E41C56480A9F199F7EEA738C4535956D20A06B89B79CA391665D8331630BC14B512C0C448EECD0026464D9DADB6780963D6058009C0A3BDC03A6846FABB3CAA651AB5';
wwv_flow_imp.g_varchar2_table(49) := '623118BBD167145A6D313239E2090498003CE186994A58FF0A5C8DC620DA7F6D66258FE64CF55D05D25957EFFA50767F34A21F9F8F7BAFD8C404E0154F4CEB418F0074F68E41FFA8F96F405434D1738576391126BA2F27E849B6904D645B4201275C4780';
wwv_flow_imp.g_varchar2_table(50) := '09C07517242A70A16F0C0652BC4F7FBCEB5262451B5223EFFD1428D8202A41C458F74C5DC926B22DA122275C478009C07517980A74D2E0B7FCF22B01F36EBA91AEC45F55F3A8EC62378EBC0287FEFA735A183AFA5A7642D21C356AD1550998360CA06D4C';
wwv_flow_imp.g_varchar2_table(51) := '02694073299B09C025E0939B3DDF3B0A3440F4FC85F50DB062C3563D090317DF35E2764406CF1F33C40C9C4B7C2188519065A4FF82A9EBCA0DB701D9A28BD24E0790E8F4B41FF75EB29909C0656FD079310DFEC1B1A8A149CDE27A58BEE52E28B7BCD2BB';
wwv_flow_imp.g_varchar2_table(52) := 'EBEC3B0051B38E5139CB886A7DE1202991A59CE4C3D4A909E83E7FCAC82EAFAED16C219BF44C223AB2D9C66675D1BC9F27024C00F304CCCEEA34003AF1973F79F0AFBCED1E6C4640517925040A821807884D4DC1F855F39755CBF4E0D7F8E553A0C6E244';
wwv_flow_imp.g_varchar2_table(53) := '150806A1106D0010403685172D06FD433693ED84819EC77BF90828F29BE4160901FA01A601400381D2146880D040011C3030FDA90A9B2FD81C3A7F743AD7BBBBA14EF3D4A2BAD6D41DD0A695B7EF00B211A63F643B61C024300D880B3B26001740A7263B';
wwv_flow_imp.g_varchar2_table(54) := 'FB46810600C52984162E82461C208003052C9F05A15A23D57FD646021086585B237D67DF36E45584AC04002084A2D9585DBB08F40F6170012F7BEAE97CDF7BCD3E2600173C7265703C61F0D38068BCBD19000708247DCAF01C5ACFEA3A63FEBAEA7959EF';
wwv_flow_imp.g_varchar2_table(55) := '9DF8D9C569CDF5F74C0228B7AC61187AA28DABB635837566439708AF2226461D8E48438009401AD4F1867A4626A17B68329EC0EFAA700DD080104A6A579454D640B0B0006B028CDDE887892BE6029B9699ED97033380F14BC78D3F1D292C2A8674FF2D48';
wwv_flow_imp.g_varchar2_table(56) := 'B6AEFE1091408DA17D1762D28BD818191C918240EA5E27A569FF3542FF92736520FECF3B647D495919ACDADE0C3420289D2E2CAC5F6E14F5FCFC55237E5311076600DD877F6CA8548397318D448A885002487C4D50525E6E945E466CA6F8F541061E3222';
wwv_flow_imp.g_varchar2_table(57) := '4C0032509E6EE3DA8D71C059B296A215F2B577EC022510FF75D732D37C552F6E304A2EBEF93218428CDC2C2276CF00D0B04B6FBC6428125A6CFE45B8919914518285B0667B136210BF590845C0B51BF9FBDC4092F99E4832014872C3F8540C7A47CCFBFB';
wwv_flow_imp.g_varchar2_table(58) := '97ADD9000525E6AFDF6C6A9456D542617131D067B4BF17C63A6D580CB479063076FE088C0D0F928A40D37F3A75D112737C15962E8065B76C00FDD383A70184959EE6BDB3083001388BAF21BD1B3BB69E282C29819A86B57A32A37DED12F334A0FB884DA7';
wwv_flow_imp.g_varchar2_table(59) := '0119B59C59A5AEC3A64E8B1AE6F747A6B52BD668A4A1B584C44424A0C5F9CB710498001C8738DEC0D078FCE6184A2D6E5835E7793FD5B386D09206237901A7DAEAF8A891763B42BA5C3CB4D750A3BACE242B23739688508250D7D068D4B062656472C411';
wwv_flow_imp.g_varchar2_table(60) := '0498001C813551282D6C8D4DC68CCC8A9A3A239E698456D4CB2BABB4EA93A323D0F7E60B5ADC0B5F7D877E68ACFE938E4515713DE7A35B45AD7997E02862956F7F26321F2C64D6650290803675686B332595216B32E3F89255EB8DBA675FFDB63D8B8186';
wwv_flow_imp.g_varchar2_table(61) := 'C42C23B12868BA4C1F5EBF7AE3746C7EBBE28ACA84034671CD242183138E20C004E008AC8942ADFF8C5350588885D92DC157D62D83225C3F400130DC731D86DED9475157C38D63ED30DC1B7F65594969192C58B4342B7DE86A482018308EE519800185A3';
wwv_flow_imp.g_varchar2_table(62) := '11260047E18D0B8F59AE6DEB03385E32DF6F014B579B2BE6E7F73E3D5F0166FDEC38C83C7E3AD6B9F799E91840FD6A73866264CE2352545266D4B662666472C4760498006C8774A6405CD83632E90618239145A4BABE110AA6EF0CECE97C2FFB37FA5895';
wwv_flow_imp.g_varchar2_table(63) := 'CA420F3A64F8E441E8B9789AA29A4E55F52BB578B65F8140FCC9473ADE5C31A1546E072F6BCF04E065EFA4D04D280A2C59695E423CF5DDAF00C45C182ED1289CFC0EB63DAD637DE37A1082BBD3341C39B3638FE58CAB4C456BF0BAB93E0B18BC7619FA71';
wwv_flow_imp.g_varchar2_table(64) := '15DE2C9513EB7BE35918EA8EBFA9986EFCA9597E8B9C86B9155B116002B0154E39C268C1AC61DD16A3B193CFFF3DA812FF3D481D1D82133FF8BAD17EC3BA4D202CD377A380239E478009C0F32E4AAD606869A3F120CDF8F00DB8F2C2DFA6AEE840EEA517';
wwv_flow_imp.g_varchar2_table(65) := 'BE665CF72FC3CB77D5B82EE140337921D2EB46300178DD4369F513B0F2D6ED46E9997DCF01DD8F6F643814193DF33338B7DFBC0969C5265307879A64B10E22C004E020B84E8B2E0B2D8270DD12A399A3DFD8EDE8A9004DFDA90DBD417AD1676995F94C3F';
wwv_flow_imp.g_varchar2_table(66) := 'F027E7106002C83997252A1CAE5F61648CF475C1A5E7BF6AA4ED8E5C78F62F6074D0FCCFBFB0E50125BBDB6279721060029083B323ADDCE8BA02670EBF9120FBDC817F83D1D38712F2EC488C9C7A1D3ADF783941D4E9233F05D2212193130602B9106102';
wwv_flow_imp.g_varchar2_table(67) := 'C8052FA5D0B1ABF3249C7AF300C452DC0370E4C936880E5C4F71547659D1BEF7E1089E5E241F1D8B46351D4897E4324EE706024C00B9E127534B55850B47DF80CE13E64B410A020256D5944010F754717C68108E7FFD0BA04E9AAF1FA3FC6C823A310A47';
wwv_flow_imp.g_varchar2_table(68) := 'FFEEF3303132AC1D4E6DACC6B6A84D2D03BF48974BEFE0AC0375C3246F39840013400E392B363509A70FB5C3F5CB170CAD8B820AACA92D85F2C200ACA82E36F27B2F9E81F3DFFE9291CE2A8203FACCD3111878DF6C8FDA28C3B6A84D6A5B977BEDE2794D';
wwv_flow_imp.g_varchar2_table(69) := '37D251CFE3BDF7116002F0BE8F340D274787E1C4EB2F437F8F39B52F2F0AC09A5AFCE557E24FF694E1C05C54414F1B6A87C0C5375F83EED79E8E2792BFE38724E726A4BB5E7D0AAEBCFDBA9147B2A90DCA08629BD436E940690AA4DB899FEC85C9B1F86C';
wwv_flow_imp.g_varchar2_table(70) := '81F2FC1A72C56E26801CF0D4E840371C3FF8128C0E0D19DA5697066155B80414913892EB90002A9018F48AEF3CFB0F30F8D68FF4A4B957AD514B623A7BE0D00B70FC07FF389D02A0814EB28D0C8C50DBA403E982496D1BBD71038E1F405D077BB5347F79';
wwv_flow_imp.g_varchar2_table(71) := '1B0126006FFB07063FB804EFBCFE1A4C4E98FF2550B7A0101AAA8AD36ABE1C4F050A832631FCFCA92FC189BFFA2DB8F6E23F40D7ABDFD4421F2E22EA02FACE9FD4F2A8ECDA8B7F0FC7FFF237E1F0B7FE582F069245537F23232942BA904E7A36E97AFCE0';
wwv_flow_imp.g_varchar2_table(72) := 'AB9AEE7A1EEFBD8900138037FDA269F5C1D9E3F0EE5BAF03A8E6D37E0D38B81795176AE5E9BE028A809521F3D480EA5D3F7D0C4EBDF8341C7FFEEB5AE8E934FF6084E27AFEA917BF055D67DEA143B440B21A5116EDB58C345FA413E9A617ABA833E9DE75';
wwv_flow_imp.g_varchar2_table(73) := 'EE849EC57B0F22C004E041A7D0E0E9C473EF8BEF9A0351414FD1EA7B7589F9CCFC6CAA170715A085BA92423C70B68AB394951428B01617188B50D62CD58C22D28D74245DF5CCCE53C7B4AB1664939E97EFFB5CB22FFBDE914B56E690AED1C90938FDD31F';
wwv_flow_imp.g_varchar2_table(74) := '43D7954B86D674C96D4D4D2994E1229F919941443F6E45A818169617C082E20094E1FA0005BA9CA78BA038E551A03A54978E210221197ABD4CF6A423E96A3D8EAE5A904D7C85201304E5D651E436C7ADCD86C0243D668B8B7D03BD3D46B562FC15A68198';
wwv_flow_imp.g_varchar2_table(75) := 'E9AFB071A02552591C84C50B8AB4D382D5E112A0B0A0C89C495039E551A05307AA4B791611F38A92AEA433E9AE1F48369DC0AB187C854047C41B7B26006FF80186BAAFC2B1032FC3D8C888A111FD1ADF82BFFC413CA737327324423A93EE1538E3D055A6';
wwv_flow_imp.g_varchar2_table(76) := 'AB18748560A8FB7D3D8BF72E23C004E0A203A626C6600C2F97751EFD099C3CB41FA293E64A7FB8AC40FBC5766AEC275D3D740405D2BD11671C648BDE005D213879A803C866B27D6AC27AB7E2CCCB91FA71B9B2CF353D9900247BEC465F2FBCF96FFFA285';
wwv_flow_imp.g_varchar2_table(77) := 'C3AF3C8FBFFA7BA1EBF2C5042D16E365BEA59545097976275489638D6C219BAC3690CDC70EEC85C3AF3CA7614198DCE8EFB356E1B80404980064809CE1CF2D9D33AFAE29C105BB42C7B5A25F67BD116B5CCFB37BBF102F5D926DB43E90896C2543CC3291';
wwv_flow_imp.g_varchar2_table(78) := 'C575D223A0A42FE212BB10A0F360EBA5B164B974B9AD1E7FF1E9921BADA227973B91AE2C495C0474A28D649964DBBA85A5B0A4B210C8E6E4723D4DF71C2CB0AC1DE8F9BCB71F01C57E912C3119015A10BB7551B9F6C41E3DB5A787F58B4A61CB9272A015';
wwv_flow_imp.g_varchar2_table(79) := 'F31A3CE74F3ECEC974395E52DC585706B76228C3B8936D25CBAE2D2B04B2996C270C743CF43DE94424907C9CD7D3B9A89F1402288CC6A2B9088E9D3AD38C96069D351406A4C09FD60C22A68062DE329CB6A28305848115138A3BD85CCE880E42704286B2';
wwv_flow_imp.g_varchar2_table(80) := '527A602C50E87B0290E14C6E237F105025FD684A210059C6E48FFBD912BF23100BCA99354B210059C6F8BDD3B0FDEE216077CBC5429DB25B662A795208409631A90CE43C46201711884D46A59C364B218089C9C0682E3A81756604DC42600A0AF36711B0';
wwv_flow_imp.g_varchar2_table(81) := '0A6ACD1BDCDD4294DB6504720801596346CA0C4044BE33A102586FFACE2157B0AA8CC0EC08D85D4A6385C68CDD7253C9934200D4B000F51AED3930028CC0EC08C81C2BD20800403001007F1881B911504174CE5DCB9E1AD20840003001D8E3339692E708';
wwv_flow_imp.g_varchar2_table(82) := 'C81C2BD2082006702ACFFDC6E6F91001274C5601F26F06A008F508F087116004E64440E65891370388059800E6743D576004006212C78A34020843FB7BE85C3C13C06FDE180146201D0223D363255DB9ADF9D20840440007BF386DABF62C8C1170110187';
wwv_flow_imp.g_varchar2_table(83) := '9A3E161F2B0E494F122B8D00E2EDAA7C1A100782BF19817408481D2352094008B53D9DD59CCF083002003846F248D4922500000606494441549700D468E005005031F0C6083002331150A3D1D80F66663B97237506106E6BBF0C208E027F18811C47C019';
wwv_flow_imp.g_varchar2_table(84) := 'F5C5D1DAB683579D919D5AAA5402201554507F447B0E8C00239088801B63433E01A80A1340A2DF39C50868088898F29C1691F8A5486C4B6BAA66F18D83B80C70414BF01723C008E8085C0C09F8999E90B5974E00E237DE9A0410DF00FE3002398A80436A';
wwv_flow_imp.g_varchar2_table(85) := '3F2922ED52DE0368D55F3A0150E34A20F824EEF96A0082C01B2380084C8958F49F702F7D738500AA1FFD319D02BC2CDD5A6E9011F0200202E05F436D0713FF2156929EAE1000D91653952768CF8111F03B025155F98A5B18286E355C1B696FC7B65FC2C0';
wwv_flow_imp.g_varchar2_table(86) := '1B2390330838A0E84BD363C101D1738B748D00483545C4BE407B0E8C805F1110023EEFA6EDAE124075CB81B7F1FCE7793701E0B61901B710A0BE1F6AE938E656FBD4AEAB04400A4CA9CAE7703F84813746C04F080C2B4AF0F7DD36D875025818693F0342';
wwv_flow_imp.g_varchar2_table(87) := '7DCC6D20B87D46602E04EC2C1742FD5CD5633F3E6BA7CC6C64B94E00A474685DDD5F01A80728CE8111F0010207432DFBFFCE0B767A8200C4A7BE138DAA815F4140F8540041E02DAF11180E28C1CF78C5424F100081A19D0A80FA08C66318786304F21181';
wwv_flow_imp.g_varchar2_table(88) := '980AE2D35E98FAEBE07A860048A170EBFEEFE16591FF47710E8C809710B04517A1FE7E4DEBBE676D916593104F1100D9146AE97802D703E859014A726004F20581AF865BF6BB76C75F3A103D4700A468A86EE43770BF17036F8C403E20F06C48EDF83F5E';
wwv_flow_imp.g_varchar2_table(89) := '34C49304408F0C8FABC31F0701DFF72268AC132390290274B30FF6E58744043CB9B6E5490220709744DE1A093DD6F15F4085C729CD8111700B816CDB1520FEA8BAA5E397A82F672BC3E9E33C4B0064382E08AAE148C763AA00BA6C12A53C0E8C400E2030';
wwv_flow_imp.g_varchar2_table(90) := '21001E0AB5EEFB43EAC35ED6D7D304A00357D3D2F14D55C4EE0110EF027F18016F23702C1653EE09B5763CE36D35E3DAE5040190AA352D077E3AA88AAD186FC33089813746C04B08609F147B4275C3DB6ADBDAA5BFDB2F5B20728600C8C09591F6B1706B';
wwv_flow_imp.g_varchar2_table(91) := '4724A6C66E55017E48791C18012711C840B60A427C37AA2A1BC2ADFB5A68013B83633C5325A7084047AD3672E0BD9AD68E8F0AA1EEC0BC8318786304A42380FDAF5D11B02DDCB2EFBFC6EF6495AEC24D37989304A05B1D6AD97F1067043B20A6DC2D407D';
wwv_flow_imp.g_varchar2_table(92) := '5A0518D7CB78CF08388100F5310CCFE0E0DF81FDEF5E5CE53FEC443BB264E63401E82085DBDADF08B5EE7FB85055968280CFABA0BAFE98A5AE1BEFF306817342882F501FAB69ED7808077F5ECC3CF38200F42EB620D2DE1D6EE9F8B39AD6FDAB01D48FA8';
wwv_flow_imp.g_varchar2_table(93) := '2AFC0D965DC2C01B23306F04F0804BF863F2B700E21770A6B92AD4B2EF4FA88F411E7DF28A00AC7E09B7EE7FA926D2F1DBE1D68E0645C4B6AA02E8A5231D586718036F8C402A04A86F601F515B1455B98DFA0EFE98FC56B8755FDEDE969EB70460F56E75';
wwv_flow_imp.g_varchar2_table(94) := 'CB81B76B5A3A1E4787EEC4501E5063ABD4187C125475B700A077121EC1FA52FF9515DBE3CD3D04C8D74734DF631FA0BE105082ABA96F60D8196EDDBFA73AD24E7DC23D0D25B5EC0B0248C6B22A72E05C4D5BC7F7C391FDADA1D68E8F875B3B88EDEB712F';
wwv_flow_imp.g_varchar2_table(95) := '42D565C5C8FED57859673104A021A0406350813548161B454CDD1253D56D3111DBCEC18318A06FC847E42BF219F98E7C48BE249F926FC9C718C8D7B769BEC73E407DC14BCFE827F75727D3BE2480D90015BFFBE238B27F3F5ED6B9167EB4E352D5631DE7';
wwv_flow_imp.g_varchar2_table(96) := '2B1FEB388D647122D4B6FF686D64FFCF6B5B0EBCC5C18318A06FC847E42BF219F98E7C48BE249F926F67F3BDB5CC2F712600BF789AED64045220C004900214CE6204FC820013805F3CCD7632022910600248010A67F91B013F59CF04E0276FB3AD8C4012';
wwv_flow_imp.g_varchar2_table(97) := '024C004980709211F013024C007EF236DBCA082421C00490040827FD8D80DFAC6702F09BC7D95E46C082001380050C8E32027E438009C06F1E677B19010B024C00163038EA6F04FC683D13801FBDCE363302D30830014C03C13B46C08F083001F8D1EB6C';
wwv_flow_imp.g_varchar2_table(98) := '3323308D0013C03410BCF337027EB59E09C0AF9E67BB19014480090041E08D11F02B024C007EF53CDBCD0820024C0008026FFE46C0CFD63301F8D9FB6CBBEF116002F07D176000FC8C0013809FBDCFB6FB1E012600DF77017F03E077EBFF1D0000FFFF80';
wwv_flow_imp.g_varchar2_table(99) := '290E2F00000006494441540300551FD8C48823390D0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(9292323946767705)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF40000022D494441547801EC934B6FD34014858F1F69FC20754B2071ABBE8260531081B22F1BF82B20F12F104B58B341620508B187EE9A0AB1423CA42E5091281094A2D6';
wwv_flow_imp.g_varchar2_table(2) := 'AE098A9DC6B1EB1A7B8C13B5551B8FABAA52652B671E676EEEFD7435C31AF7E7FD93148B13FE3280AC0359078ED4810D878716E8282F393580E17018ABDE845A9D87E172A9195201585D0FCAA51BE0F3422011CAC539B41D2F150435801F94D9B001ABA9';
wwv_flow_imp.g_varchar2_table(3) := '43FBFE85C86A6E42EB0407297ED4002D7B1B57EE3E42E5DEE35D9ABDF31066D0195A066A806E7E14C2CC55F88E8D9F2F1E1085EBD0B3878669EB831A409ABE4C8A782D1D725125F2CC4D8061204DCE82F6A306C88D94490DFEDC2484F20C04B502BE3811';
wwv_flow_imp.g_varchar2_table(4) := '794A89CC34033580E7F46F5BE1DA6D14AAB77AF53CCFEDAD932EA800FE6CB9301BABBDDC3BEDBF08151BADC637343B74108901C2B72F5E9803E775E37A70F47AA05FD1DEF7C1B95B102AD711C646E6E03131802D9D87A24E415646612DD7F66536971751';
wwv_flow_imp.g_varchar2_table(5) := '385B0A62A6618BC57DE7071989017859213986CB13587DF304D8EEB7DA77BBF8B1F01485D2FFCB288F90D8244362803819C3B090853CF4A5E7B105BDF68C780CC3445E3C47BB43472A00DFDFC1FACA2748E66FE86F5F427BBF10E8358C77AF209A6B58FF';
wwv_flow_imp.g_varchar2_table(6) := 'FA197E70170EADB8E7303140CBD050FFB004D95A83986331263160561603D5A04A2CF164B381FAC71AC2D83D750EDC260698CAB5319EEB20CFF7FF72668843A8387B7836CE7710C6C6DEA0B99F6D50E4319D670059074E7F07063D9E7F000000FFFFFE4C';
wwv_flow_imp.g_varchar2_table(7) := '71E800000006494441540300CC4F05B04729B7E40000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(9291509736767693)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20260820174222Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174222Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA00001000494441547801ECBD099064C779DFF9BDBAFBBE7BBA7B7AEE13F7310009082448CBD6DAA40E4B5CCB1B1BBBB243D2AE3662575EAD24CA8A90B59236B4DE9577';
wwv_flow_imp.g_varchar2_table(2) := '236C9DD4455A2615A6455294440A144512204002C431C0E01A60EEFB9E9EE9E9E9BBEE7266CF3430335D2FDFABAA5755EFF875747555657E99F97DBFACAEF77F99F9F2C5A6FFAF272B3C60C06780CF009F013E037C06A2F51988093F1080000420000108';
wwv_flow_imp.g_varchar2_table(3) := '448C80080220725D4EC01080000420000104009F0108400002108040E408E8801901D01478400002108000042246000110B10E275C0840000210883A811BF123006E70E02F042000010840205204100091EA6E82850004200081A813588D1F01B04A8267';
wwv_flow_imp.g_varchar2_table(4) := '084000021080408408200022D4D9840A01084000025127F07EFC0880F759F00A0210800004201019020880C8743581420002108040D409DC1A3F02E0561ABC860004200001084484000220221D4D981080000420107502B7C78F00B89D07EF2000010840';
wwv_flow_imp.g_varchar2_table(5) := '00029120800088443713240420000108449DC09DF12300EE24C27B084000021080400408200022D0C9840801084000025127B0367E04C05A26A440000210800004424F000110FA2E26400840000210883A816AF12300AA51210D02108000042010720208';
wwv_flow_imp.g_varchar2_table(6) := '80907730E1410002108040D409548F1F01509D0BA9108000042000815013400084BA7B090E0210800004A24EC02E7E04801D19D221000108400002212680000871E7121A0420000108449D807DFC08007B36E440000210800004424B000110DAAE253008';
wwv_flow_imp.g_varchar2_table(7) := '40000210883A0153FC0800131DF220000108400002212580000869C712160420000108449D80397E0480990FB9108000042000815012400084B25B090A0210800004A24EC0297E04801321F221000108400002212480000861A712120420000108449D80';
wwv_flow_imp.g_varchar2_table(8) := '73FC0800674658400002108000044247000110BA2E25200840000210883A0137F12300DC50C2060210800004201032020880907528E1400002108040D409B88B1F01E08E1356108000042000815011400084AA3B09060210800004A24EC06DFC0800B7A4';
wwv_flow_imp.g_varchar2_table(9) := 'B0830004200001088488000220449D49281080000420107502EEE34700B86785250420000108402034041000A1E94A02810004200081A813A8257E04402DB4B0850004200001088484000220241D49181080000420107502B5C58F00A88D17D610800004';
wwv_flow_imp.g_varchar2_table(10) := '2000815010400084A21B09020210800004A24EA0D6F81100B512C31E021080000420100202088010742221400002108040D409D41E3F02A076669480000420000108049E000220F05D48001080000420107502F5C48F00A8871A65200001084000020127';
wwv_flow_imp.g_varchar2_table(11) := '8000087807E23E0420000108449D407DF12300EAE3462908400002108040A009200002DD7D380F01084000025127506FFC08807AC9510E021080000420106002088000771EAE430002108040D409D41F3F02A07E7694840004200001080496000220B05D';
wwv_flow_imp.g_varchar2_table(12) := '87E310800004201075028DC48F0068841E6521000108400002012580000868C7E1360420000108449D4063F123001AE34769084000021080402009200002D96D380D01084000025127D068FC08804609521E021080000420104002088000761A2E430002';
wwv_flow_imp.g_varchar2_table(13) := '108040D409341E3F02A07186D400010840000210081C010440E0BA0C87210001084020EA04BC881F01E00545EA80000420000108048C000220601D86BB1080000420107502DEC48F00F08623B5400002108000040245000110A8EEC2590840000210883A';
wwv_flow_imp.g_varchar2_table(14) := '01AFE247007845927A2000010840000201228000085067E12A0420000108449D8077F12300BC63494D10800004200081C010400004A6AB70140210800004A24EC0CBF811005ED2A42E084000021080404008200002D251B80901084000025127E06DFC08';
wwv_flow_imp.g_varchar2_table(15) := '006F79521B042000010840201004100081E8269C840004200081A813F03A7E0480D744A90F02108000042010000208800074122E420002108040D409781F3F02C07BA6D408010840000210F03D010480EFBB0807210001084020EA049A113F02A01954A9';
wwv_flow_imp.g_varchar2_table(16) := '13021080000420E0730208009F7710EE410002108040D40934277E044073B8522B042000010840C0D7041000BEEE1E9C830004200081A8136856FC08806691A55E084000021080808F0920007CDC39B80601084000025127D0BCF81100CD634BCD108000';
wwv_flow_imp.g_varchar2_table(17) := '04200001DF124000F8B66B700C0210800004A24EA099F123009A4997BA210001084000023E258000F069C7E0160420000108449D4073E3470034972FB5430002108000047C490001E0CB6EC1290840000210883A8166C78F00683661EA87000420000108';
wwv_flow_imp.g_varchar2_table(18) := 'F8900002C0879D824B1080000420107502CD8F1F01D07CC6B400010840000210F01D010480EFBA0487200001084020EA045A113F02A015946903021080000420E0330208009F7508EE400002108040D409B4267E04406B38D30A042000010840C0570410';
wwv_flow_imp.g_varchar2_table(19) := '00BEEA0E9C810004200081A8136855FC08805691A61D084000021080808F0820007CD419B80201084000025127D0BAF81100AD634D4B10800004200001DF104000F8A62B70040210800004A24EA095F123005A499BB6200001084000023E218000F04947';
wwv_flow_imp.g_varchar2_table(20) := 'E0060420000108449D406BE34700B49637AD410002108000047C410001E08B6EC0090840000210883A8156C78F00683571DA83000420000108F8800002C0079D800B1080000420107502AD8F1F01D07AE6B408010840000210683B010440DBBB00072000';
wwv_flow_imp.g_varchar2_table(21) := '01084020EA04DA113F02A01DD46913021080000420D066020880367700CD430002108040D409B4277E04407BB8D32A042000010840A0AD0410006DC54FE31080000420107502ED8A1F01D02EF2B40B01084000021068230104401BE1D334042000010844';
wwv_flow_imp.g_varchar2_table(22) := '9D40FBE24700B48F3D2D43000210800004DA460001D036F4340C01084000025127D0CEF81100EDA44FDB1080000420008136114000B4093CCD420002108040D409B4377E04407BF9D33A042000010840A02D0410006DC14EA310F007814AC51F7EE00504';
wwv_flow_imp.g_varchar2_table(23) := 'A248A0DD312300DADD03B40F81161328ABA3FEE585BC1C9B5E568F25B9A25E174A2881167703CD41A0ED0410006DEF021C8040EB082C17CA72686A492ECDE565315792A57C592EA8D747AF2EC952A1D43A476809029127D07E000880F6F7011E40A02504';
wwv_flow_imp.g_varchar2_table(24) := '66B34539796D59AA9DEDEBB493D359B9AE6C5AE20C8D4000026D278000687B17E000049A4F605E9DED9FBD9EAD7AF05F6DBD58AEC8F9D99C68A1B09AC6330420D01C027EA81501E0875EC007083491C0F45261E5CCBF54766EA458AAC8A999AC5C53659C';
wwv_flow_imp.g_varchar2_table(25) := 'ADB1800004824C000110E4DEC377083810B8BA585073FC39A9D4B2C64FD99E532301530B7987DAC9860004EA23E08F5208007FF4035E40C05302EA18BEB2BA5F0FE9975D9CF9DFD9B8160C17E7F2A2AF16B8338FF710804038082000C2D18F440181DB08';
wwv_flow_imp.g_varchar2_table(26) := '5C5067F07A75FF6D8975BCD1570BE8D1803A8A52040210B021E0976404805F7A023F20E00181B23AF5BF3097133DF4EF41752B554CAB6984B3D7732BAFF903010884870002203C7D492410904BF33935F45F7045229EE99444C2DD57805E14A88585AB8A';
wwv_flow_imp.g_varchar2_table(27) := '318200040C04FC93E5EEBFDF3FFEE20904205085809EB33F7B3DEBFAE03F30342CBB1FFF8772CF63FF4006C627C5CDCF95851B0B0ADDD862030108F89F0002C0FF7D8487103012D0C3FEFACCFFDA52D168B79AD9373C229B1F7C423A3B3A25D53B2C9BEE';
wwv_flow_imp.g_varchar2_table(28) := 'DE230323A3ABD9C6672D022EAA2906A311991080802D013F652000FCD41BF802811A09A8297F393F9B95297576EEA6E8C0E8B86C7FE423924867DE334FAAD7DBF63C2903EB26DE4B33BDD06D5D9AE712411323F220100402088020F4123E42A00A017DE6';
wwv_flow_imp.g_varchar2_table(29) := 'AF87FDDD9EF90F8D4DC8E6879E90582CBEA6364BA56DB9EF511959BF714D5EB584CB4A009C51530ED5F248830004EC08F82B1D01E0AFFEC01B08B822A0E7FC2FCDE764C6E5B0FF803EF8AB61FF447CEDC17FB5C1782A231BD474C0A0B25D4D333DEBB659';
wwv_flow_imp.g_varchar2_table(30) := '186822441E04FC4D0001E0EFFEC13B08542570511DFCF57C7CD5CC3B1287272665AB3AF8C762CEFFEEF1644AB6AA51822155E68E6AAABED53EB0595055342442600D01BF25387F23F8CD63FC8140C4094C2F155C5FE73F343E291BEF7B5C0DFBBBFF57B7';
wwv_flow_imp.g_varchar2_table(31) := 'AC986CBAF75119DDB0C515E9CB6A3AE0CAA2BB4B0F5D5588110420D01202EEBF155AE20E8D4000022602F3B9A2E89DF9F41480C94EE70DAA83FF9607BF4FE2F1DAFFCDE389946CB8EB21191C73BE4450FBA2AF0C58C89574B33C200081AA04FC9758FB37';
wwv_flow_imp.g_varchar2_table(32) := '83FF62C023084482C05CB62867F48E7C7AE9BF43C4631B37CB96071E17CBB21C2CEDB36389A46C7BE8FB64747293BDD1CD1C2D024ECD2CCB421E117013094F10F03D010480EFBB08072120922D9657CEFCF5ED7A9D788C8C4FCAFABB1F95988B397FA7BA';
wwv_flow_imp.g_varchar2_table(33) := '948290C9BBF7889BE9007DBB617D0F02EDAB63BD1840206204FC182E02C08FBD824F10B88540A1549113D3CBA29F6F49AEFAB27F744C36A9617F4F0EFE375B88AB91800DBB1F90DE61E7CD82960B65393D9395B21E12B8599E270840C09F0462FE740BAF';
wwv_flow_imp.g_varchar2_table(34) := '2000014DA0A40EA467AE675D1DFCBB7AFB64F3FD8D0DFBEB36AB3D62C9F4CA7440575767B5ECDBD2B24A049C5153157A9F82DB32780381C812F067E008007FF60B5E416085C079752075B3B84E5FC3AF2FDF4BA6522BE59AF127A144C0E6071E937487B3';
wwv_flow_imp.g_varchar2_table(35) := '08985D2ECAD545760B6C463F502704BC228000F08A24F540C0630257170B32A30EA44ED5C65369D9F9D00725D3D5E364DA707E67FF886CBDE74189C5ED3714929B3F17E7F2A2EF2278F32D4F10882C01BF068E00F06BCFE057A409CC668BA237FB718260';
wwv_flow_imp.g_varchar2_table(36) := '5931D972CFC3D23D34E664EA597EF7E806D97AEF1E71738181BE6451AF0BF0AC712A8200043C238000F00C251541C01B027AB1DF85B99C94CBCEF56DBEF7611918DFE86CE8B1C5C0FA2DB271E73D8EB5562A22FA7E053A2647630C20104A02FE0D0A01E0';
wwv_flow_imp.g_varchar2_table(37) := 'DFBEC1B3081228952BA2AFA7CF17D591D321FE89AD3B6478C35607ABE6658F6EBB57C6376D736C408F009C9DCD8A73448E556100010878480001E0214CAA82402304F40152EFABBF94773EF51F1E9B90F15D0FA9E6EADFE847156EF877FDDD7B44EF38E8';
wwv_flow_imp.g_varchar2_table(38) := '54D17CB62453F32C0A74E2447EF808F8392204809F7B07DF2245607AB120FAE63A4E41770F8EACECD51F733309EF545983F99665C996071E93DEC161C79A2E2901A077337434C400021068090104404B30D30804CC04F430B99B457F1D9D5DB2FD814725';
wwv_flow_imp.g_varchar2_table(39) := '96CA982B6C616E2C16976D4A04647AFA1C5B3D3F97131DABA32106100805017F078100F077FFE05D040814D5BCBF5E28E7B4E82F9948C8D6879F906447F32FF7AB157BA2A34BB6DDF78824D2E67D08F4DA062D026AAD1F7B0840C07B020800EF99522304';
wwv_flow_imp.g_varchar2_table(40) := '6A22A087C6DD9C156FB9FF51E9EC1DA8A9EE561A77F60FCB96FB3E284E3F8BB992E85B083BD9910F81A013F0BBFF0800BFF710FE859A80DE28473F9C821CDF7EB7F48DB5FE723F27BFEECCEF1B9D90F14DCE5726E8C58ED75D6C727467FDBC870004BC23';
wwv_flow_imp.g_varchar2_table(41) := '8000F08E253541A02602F962592ECEE5455F2B6F2AD8DDD72F13DBEE3299F8264F5F9330BEFB21E9E8364F53E898F59A07F607F04DD7E188E704FC5F2102C0FF7D84872124A0AFF73F3B9B133DFF6F0A2F9E4CCA96071F93583C6132F3555E5CF9BAED81';
wwv_flow_imp.g_varchar2_table(42) := '0F4A3C69F6395FACC8B9D9ACAF7CC7190844890002204ABD4DACBE2130B59017C79BFC5896592E345400001000494441546CDE75AF64BAFA7CE3B75B473AFA8664D33D7B1CCDE7B22557F73B70AC080308F88C4010DC410004A197F0315404E67325995A';
wwv_flow_imp.g_varchar2_table(43) := '2C38C6343AB9450637EE74B4F3ABC1D0C466191E5FEFE8DE053512E26611A463451840000235114000D4840B6308344640CF799FB9AE86BDF5B67F86AABABBBB65FD5D7AA73F835100B236DDFBA874F59A4730F43488BE0C3200E1E022045C1208861902';
wwv_flow_imp.g_varchar2_table(44) := '2018FD84972121A087FE8B25F3D13F9648CA86FB3F288984790E3D084862C9B44CEE7E401249F3FE007A04E08A8B519120C48C8F10080A010440507A0A3F034F40DFE2777AC979E87FC3B65DD2DDEFBCB56E5080F40E8FCBC48EBB1DDDBDC82E818E8C30';
wwv_flow_imp.g_varchar2_table(45) := '080681A0788900084A4FE167A00994D549FF057580D397BF9902191A9B90D1ADBB4D2681CC1BD9B453FA46C68DBE6B3697E673A2AF90301A9209010878420001E009462A81803D0175EC177DF0D797BDD95B8964D23786CBC58A9BCC0299A76F5CA47732';
wwv_flow_imp.g_varchar2_table(46) := '4C77F51AFDD757053015604444A6EF0904C741044070FA0A4F034A6076B928FA4E7F46F72D4B363FF00149759A0F90C63A7C9E994C77C8A65DF78815330B1CBD4B60B658F67934B80781E013400004BF0F89C0C704F4AA7FBDF0CFC9C5751BB648CFF084';
wwv_flow_imp.g_varchar2_table(47) := '9359E0F37BD76D9075930E5B1AAB21137D69A09E12087CC004103902410A180110A4DEC2D7C011D0077FBDC2DDE478BAAB5BD66F0FC656BFA638DCE4599625E3DBEF9178C23C0AA0F74A58C897DC54890D042050270104409DE028060127027A18FBAA8B';
wwv_flow_imp.g_varchar2_table(48) := '55FF1BB7EF9278A6DBA9BAD0E427325DB269F7FD8EF1E875137A8F0047430C20E01B02C172040110ACFEC2DB801028ABF16B7D599BA8E16C93CBC3A3A3D237EE7CF73C531D41CC1BDAB8430687878DAE670BE595C593462332210081BA092000EA464741';
wwv_flow_imp.g_varchar2_table(49) := '08D813D0ABD9F5C3DE4224168FC9FA5D0F8A158BE2BFA125933BEE55530149132299592A8AD3148AB1023221D04202416B2A8ADF3C41EB23FC0D18017DCDBF9EFB77727B6CFD2649F50C389985363F3DB04ED66FD9EE189F66A906541CED308000046A23';
wwv_flow_imp.g_varchar2_table(50) := '8000A88D17D610702470793EE778D6DADDDD25E33BEE71AC2BEC06235B764B2A9D3686797DB928D7B345A30D9910683F81E0798000085E9FE1B18F09E48B6571B391CDC6BB1E9458BACBC791B4C6B55822E56A41A05E4FC128406BFA8456A2430001109D';
wwv_flow_imp.g_varchar2_table(51) := 'BE26D22613D0EBFDF4C1DFE94035BA6E4C3A87269AEC4D70AAEF9BD82223C343468757F65358CC1B6DC884403B0904B16D0440107B0D9F7D4960315712A79BFD5896C8C4AEFB259A0BFFAA779B65598AC9038E0B02A7E6F3A2AFAEA85E0BA9108040AD04';
wwv_flow_imp.g_varchar2_table(52) := '1000B512C31E0236042E2DE4C5E9EC5F2F7A4B764777E19F0D3A49F58DC8C66D3BECB257D26F2CAE74BE9BE28A317F20D05202C16C0C0110CC7EC36B9F11D0BBD62D3AEC5CD7D9DB27031BC377A73FAFBAA27762ABA43BBB8DD5E911162E0B3422221302';
wwv_flow_imp.g_varchar2_table(53) := 'AE0920005CA3C21002F604F42235A74D7F7A4626249EEE9452456E3E2AEA99C70D1E1589A53AA47F7C833D64955354C6D79619055028F8F51181A0BA8200086ACFE1B76F08CC668BB2942F3BFA73F9F84179FBE9BF9403DF798AC76D0CFE56DE7DEE2979';
wwv_flow_imp.g_varchar2_table(54) := 'EBE92F8B66E404F2DA5241F4A240273BF221000133010480990FB9103012D08BD2F4CA7FA3D12D99E55259B24B8B371F4BEA994776694972CB4BA2D9DC82CAF66559692D7DCB603590626B4306045A4720B82D210082DB7778EE03027A939A2587B97F1F';
wwv_flow_imp.g_varchar2_table(55) := 'B8193A17F42880BE5740E802232008B4900002A085B0692A7C04D8A6B63D7DAAAFB6B8CABE00ED814FABB71108F21B0440907B0FDFDB4A40CFFDE78A0C44B7AB13F4F6C00BB952BB9AA75D08049E000220F05D4800ED20A0E7FEF5D97F3BDAA6CD1B04F4';
wwv_flow_imp.g_varchar2_table(56) := '5A80AB4B5C117083067FDB4320D8AD220082DD7F78DF2602FAECDFCDCAFF36B9179966E7B245AE08884C6F13A8D70410005E13A5BED013D083FE57169CCF3C339D5DD2333CC6A36E06A392EEEA367E9EF45A00BD20D0684426049A4420E8D5220082DE83';
wwv_flow_imp.g_varchar2_table(57) := 'F8DF72027ADE395B2C1BDBDDFAE48FC863FFEFD765CFFFF9251EF532F8B52FCB63BFF915D9F8A11F36B2D6BB03EABB301A8DC8840004D6104000AC41420204CC04F4EA737DE6696795E8E896757B7E40C4B2D44344D4130F919A1988889548C9E4873F21';
wwv_flow_imp.g_varchar2_table(58) := 'A9CE4EB1FBD19B02CDA8A900BB7CD221D01C02C1AF150110FC3E24821612C8A933FFB9AC79E5F9C8E65D92DA70770BBD0A7753C9E10D32B2738F31C8E9C502770A34122213026B092000D632210502B6049CE69B63EA8C75FDE33FB872E66A5B09193511';
wwv_flow_imp.g_varchar2_table(59) := 'B092699978EC63C6327A14E0DA52D168432604BC241086BA100061E84562680901BDF3DCB4C341A673689D746E7BB825FE44A9918ECDF74BFFE45663C857D528805EA0693422130210788F0002E03D14BC808099C07CAE28A5B2E91063C9C60FFE3712EB';
wwv_flow_imp.g_varchar2_table(60) := '193257446ECD0462991ED9F0C83F3496D3D333CB05F3F48CB1023221E09A40380C1100E1E847A26801815987B9FFEEC11119B8F7C32DF024824DC46232F0C8C725D3D36F0C7E7699690023203221700B0104C02D307809013B024BEACC523FECF275FABA';
wwv_flow_imp.g_varchar2_table(61) := 'BBF648726C9B7EC9A30904625DFD32FEC0878C35CFE54AA247028C466442A0410261298E00084B4F12475309E855E6A64BFFAC7842461EFAFEA6FA10F9CA15E3758F99F704D0FB332C7277C6C87F5400E08E0002C01D27AC224C40AF30D7379E312118DE';
wwv_flow_imp.g_varchar2_table(62) := 'BC4BD21BEE319990E70181F4BACD32B6DD7089654564963D013C204D15F604C2938300084F5F124993082CA8334A7DE31953F51B1EFFB8581D3D2613F23C2060A53A65FD933F6EAC695E4D0368D16634221302101004001F02083810703AA3EC9BD824DD';
wwv_flow_imp.g_varchar2_table(63) := '3B1E75A8856C4F0858225D8A75A66FC0B63A3D5533B3EC7CAF06DB0AC88080814098B2100061EA4D62F19C809E4FD60F53C5E30F3C29B181719309791E128875F6CAA6C77FD058E3CC72919D018D84C884803002C087000226027AF8BF585213CB364699';
wwv_flow_imp.g_varchar2_table(64) := 'BE4119BC8F4BFF6CF03427D9B264E4833F248964C2B67EBD69935E10686B400604EA2210AE428C0084AB3F89C663024ED7958FDDF588A426EFF2B855AA73229050232E63F73E6634D36B018C06644220E204100011FF0010BE3D8162B922CB45F36D7F87';
wwv_flow_imp.g_varchar2_table(65) := 'EF7DC2BE02BFE6E8018D72492A859C48312FA25738EA34BFFA5BCDAF584CC6D42840B5ACD5B4F96CD161E7C6554B9E21E08E40D8AC100061EB51E2F18CC0CAE23FC381B16B6C9374ACDFE9597BCDAAA83C3F2DF9E3AFC9F4DFFD819CFEB35F96A37FFA0B';
wwv_flow_imp.g_varchar2_table(66) := 'F2EE1FFC9CBCF9FBFFBBBCF1BBFF4A0E7CEAE7E4D89F7E524E7FF65764E699FF24F9637BA53C7FB559EE78566FC7A67B2491CED8D6A7A700960A6601675B980C084480000220029D4C88B5135027FF727DD9BCAD6CFFC69D121F9AACBDF256945067F5C5';
wwv_flow_imp.g_varchar2_table(67) := '2BA7E5F2373E2D073EF32BF2CA1FFF1BD9FFF77F2127DF7851CEBFF3AA5C39FA96CC9E3C20B3A70EC8D49137E5DC3BAFC8C97DCFCB5B5FF98CBCF87B9F5465FE8D4C3DF339294E9D6A85B775B511CB74CBD83D1F14BB9F5259644E8D02D8E5930E81DA08';
wwv_flow_imp.g_varchar2_table(68) := '84CF1A0110BE3E25220F0814D4D1C369F5FFD0B6FB3D68C9FB2A4AD72EC8E5A7FF93ECFD9D7F2507BFF659B97AE28094B24BEE1BAA5456CA1CF8CA9FCA6B7FF84BAAAECF4AE9FA65F7E55B64A9775F1CBAEB03C6D6580760C44366C409200022FE0120FC';
wwv_flow_imp.g_varchar2_table(69) := 'EA04F481431D07AB67AAD444222EDD1BEF52AF7CF4ABCEFA170EBD2CAF7DEA9372F0A93F93FCDC4CC3CE65A72FC9C1AF7E5A5EFFD42FCADC1BDF6CB83EAF2BE8D9BE47C4B2C4EE27A7845C5E3DECF24987805B0261B4430084B15789A96102FAF23F5325';
wwv_flow_imp.g_varchar2_table(70) := '433B1F9664FF98C9A4A57995FCB25CFECE5FC8BE3FFA65599E3AEB79DB8B974ECB9BFFF9FF97A9673F2F522C785E7FBD1526541F748FACB72F5E11D162CEDE801C084497000220BA7D4FE43604F2A58A2C174A36B93792079500B0BAFA6EBC69F3DFCAF2';
wwv_flow_imp.g_varchar2_table(71) := '829C7EEA8FE5E05FFFA154D42840B3DC29E7B37240B571EA2BBF2F5A7034AB9D9AEA8DC565FCE18F1A8B680150360DE7184B9309014D209C0F044038FB95A81A20B0902B4A4189005315BD5BFD31FF5F5107E5D37FFF1939F5DC974DEE7A9A77EA3B7F25';
wwv_flow_imp.g_varchar2_table(72) := '67FEEE4F3DADB3EECAD4E8FFE0DDDFA76601D40B9B4ADCF4A74D519221106A02088050772FC1D543409F319A4E18FB37EC9054DF483D557B5BA65C91AB7BBF26A79EFD4B6FEB7551DBA967BF2C579E53D3012E6C9B6D9219DF261D5DDDB6CDE82500FA92';
wwv_flow_imp.g_varchar2_table(73) := '405B033220E04020ACD90880B0F62C71D54DC071F5FF96BB24DEDFFEBDFF974EBE2907BEFCFBAEE3EC185A279B1EFDA8DCFFC3FF521EF91F7E413EF8D3BFBAF2D8A35EEB349DD731B8CE557D954A7965A1E1E2E1575CD937D3C84A75C8F0AE878D4D2CE4';
wwv_flow_imp.g_varchar2_table(74) := 'CC533AC6C2644220A404100021ED58C2AA8F80DEFDAFA0CEAC4DA507B63D20623FE22CADF829CD5D95837FF57B522999F72AD0BE740E8ECA5D3FF0CFE5FE1FFD19197FE0C3D2B96EA3243ABAC4B2AC954752BDD6693AEFFE1FFB1965FBE3A2CBE8B2A687';
wwv_flow_imp.g_varchar2_table(75) := '5E1370F06FFE48CAD9059359F3F3541C430EF763586643A0E6F743685B086F60B1F086466410A89DC0CAD97FC5BE5CAA7F583293BBEC0D5A9433B3FF79993F7BCCB1B589BBF7C87DEAA0DEB769973AD83B9AAFD8F46DDABD5266FCAE3D8E0516CE1F9369';
wwv_flow_imp.g_varchar2_table(76) := '350DE168D86483EE6D0F8B158BDBB69257F3004C03D8E22123A204100011ED78C2AE4E40CFFF57CFB9913AB871971AFE77374C7EA384F77F4B3317E5F8B35F52151B948ACADDB2E7C3B2F1FB3EAE0EEA967A57DBAF6559B2E9898FCBE6879DEF7478F45B';
wwv_flow_imp.g_varchar2_table(77) := '7F21E5B9E9DA1AF0D83ADE3B2CFDEB37DBD6AA477656C49DAD051910A84E20CCA9088030F72EB1D544409F253A1D2486B63F2056325353BD5E1B5F3FF48AE3B5FE93F73E22EB1E325F1EE7C6AFB1873F2A93F73C6234CDCF5E95ABAF3E65B4697AA6122C';
wwv_flow_imp.g_varchar2_table(78) := '63F77FC8B619BDA8937500B678C88828010440443B9EB0D712C8152B9233DCFD2FAEFE5BFA763DBAB6600B532A4B737271DF33C6167B87D7C9E4631F33DAD49239F9F8C7A467C83CEA71E1F5E76AA9B229B603F73C2196EE249BDAB5B8D342C0269B6408';
wwv_flow_imp.g_varchar2_table(79) := '542110EE24F59516EE00890E026E09E883BFE90031A0E6D1E36DDEFCA7307D4EE62E9D3186B471CF478CF9F5646E7CC45CE7FCD405D1371FAAA76EAFCAA4267649BAB3D7B63ABDB7839E0AB0352003021123800088588713AE3D01A745627D9BEE9258A6';
wwv_flow_imp.g_varchar2_table(80) := 'C7BE8216E42C9C3920F9B96BB62D75A933F5EE0DBB6CF3EBCDE8517576AABAEDCA970B39993DF8925D766BD22D4B7A27B71BDB2A94CAC67C3221702B81B0BF460084BD8789CF35012701D0313C2956AABDF3FF73678F18E319DD7AB731BF914C53DD9572';
wwv_flow_imp.g_varchar2_table(81) := '49E61D7C6BA46D77652DE9DBA8C48F120276F64E7D6C578E740884910002208CBD4A4C3513D07BC53B9D1D768C6CA8B95EAF0B14725963957DE31B8DF98D643AD5BD74ED5223D5375ED612E91ADF22B178C2B62E04802D1A32D610087F020220FC7D4C84';
wwv_flow_imp.g_varchar2_table(82) := '2E08E80343C96103A0D48079219C8B661A362964978C75A4FA868DF98D64A67BCD75E7E6AF3752BD27653B27D5344D5C29019BDAB285B2B00EC0060EC991238000885C97137035024BF9B298EEFF93C874482CDD59AD68EBD24A45C965978DED35D347CB';
wwv_flow_imp.g_varchar2_table(83) := '21FE9C1E9D28B577CBDD44FFA82462F65F6B5AE8E50D577A18E1921929025108D6FE3F250AD11323046E12D0977C2BF46600001000494441548889615F9D814DBBC54A75DCB46ED3931573DCD4C7741543E35E1B00E9CAF5C1DF70F0D526CD7EC49219E9';
wwv_flow_imp.g_varchar2_table(84) := '1A1CB56DA6A0549EBEDAC3D6800C084488402C42B1122A04AA12D023FFFACCB06AE6CDC4BE0D3BDB2F00D4C13595CEDCF4A8FA5329B7583DC383D492C3F443BAB34B944291B6FEA8D1FFEE51F35A8DAC12016DF591C60340201A2E2200A2D1CF44692050';
wwv_flow_imp.g_varchar2_table(85) := '51A7CD7A17408389748D4C8A954C9B4C5A9297CAA883ACA1A5FC6CF3B6E4CD396CF79BEEE93778D6BAACEEF5E64B019902685D5FD092BF092000FCDD3F78D70202FA84B06CB83C5C5F559659B7A9059E3837914C9B45C8BCC32641CE2DD85BCC5D3C6D9F';
wwv_flow_imp.g_varchar2_table(86) := 'A972323D03EA6FFB7F3BC6B64A2C99B275C449ECD91624233204A2122802202A3D4D9CB6040A0E9BC3C4D4B072B277C8B67C2B33BA1C86B7AF9E3CD03477AE9E3C68ACDB69131E63610F3333EB778965B833A0BE0AC061358387DE501504FC4B0001E0DF';
wwv_flow_imp.g_varchar2_table(87) := 'BEC1B3161128E82100435B998175124BB5F90A809BFEF56CBA4B1DDCECFF6DE7AF5E96A573E6CD826E5655D3D3C2D9C3B2387DD9B68C3EE3EEDDF501DBFC5666C4FB46259EB41F01D06B3ECAFA4F2B9DA2AD0011888EABF6DF24D16140A4112750308DFF';
wwv_flow_imp.g_varchar2_table(88) := '2B363DEBB7891FE6FF952B921CDD22039B77EB97B68F13AF3E2B150F4F71755D27559DB60DAA8CDE9171494D366F1742D584EB5F2B9E94CE8161B1FBD16B3E0A08003B3CA44788000220429D4DA8D509E48BE6A365F7D866B13A7AAA176E716AAC6748C6';
wwv_flow_imp.g_varchar2_table(89) := '1F78D2D8EAC2F4949C7FE5EB469B5A32CFBDF477B278ED8A7D11CB92F1073F22A29EC50F3F6ACAA6C73055A28FFD5C0AE8878EF2A70F51F20A0110A5DE26D6AA049C168575F96401E0AAF303F77D58328363AB6FAB3E9F7BE735B9FCC67355F36A49BCF4';
wwv_flow_imp.g_varchar2_table(90) := 'FAB372FEC03E639154F7808C7CE8BF35DAB43AB3578DDA881202D5DAD5722FCB6640D5D0901631020880887538E1DE4E60B95016C735003E130089E18DB2F5C91FB93D902AEF4EEE7B5E4EBFF8776A3A401FF2AA181892F430F9E9EF7D4D4EBDFE82C14A';
wwv_flow_imp.g_varchar2_table(91) := '65A9B3FE6D1FFAB8C4BA07D51BFFFC76ADDF2E09BB1B37291C7A04404F6DF8C7633CF107816879810088567F13ED1D04F48AF0921E13BE237DF56D5CFD87241DF6C05FB56DE5F3F09E7F2C5DE39B1C9BBCA8CEDEDFF9EB3F91C51A1606EA057FEFFCF51F';
wwv_flow_imp.g_varchar2_table(92) := 'CBC583AF3BD6DF35B25E46BFFF5F38DAB5DA203DA604403269DBAC9EF6D13780B2352003021120A0BEDE2210252142C086801600A605615D3D7D62C5ECEF2E67536DD393637DA3B2EBFBFF99AB7616AF4DC9FEBFFF821CFEDB4FCB95FDDF93E5A933525C';
wwv_flow_imp.g_varchar2_table(93) := '5E5C1919D067FA05F57AE9F219B9F2F60B72F8AB9F9677BEF145F39CFFCD5663C9B4ECFEF8BF102BDDE62D926FFA73EB535C89B64422796BD26DAF0BE5B21874DF6DB6BC890E81A8458A00885A8F13EF6D04B400300D05A7BB7BC5B26C26936FABA9F56F';
wwv_flow_imp.g_varchar2_table(94) := '7AF7FCA0ECFA81FFCE75C333972FCAF157BE2D6F7DF5B3F2DA7FFEF7F2CA67FEEF95C73EF5FAEDBFFDAC1CDFFBACCC4C5D74579F15931D1FF911E979E863EEEC5B6D154F482295B26D558FFA544C377FB02D490604C2430001109EBE24923A086801602A';
wwv_flow_imp.g_varchar2_table(95) := '96CC748A15F3E9BF893AC31DFB27FFB36C7EF2C74C2134256FFD834FC8F80FFD6F22FED446A27FE2766B0054A63EFB37093F65C26FE408442F609F7EB345AF2388B83D04F499A0A9E5945EDC66F9F7286725D3B2E99FFEAC6CF8E03F3685E15D9E62317E';
wwv_flow_imp.g_varchar2_table(96) := 'DF63B2FD7FFC0D9158DCBB7A9B5053C270F7467DF0D722A009CD522504024300011098AEC2D16610705A08961C582762F9FBDFC44AA664EB3FFF25D9F5B19F50AE36EFA01C5773FDBA8D5D3FFDEF44B7293EFF89ABD11B938B7AFD83299FBC68118862B4';
wwv_flow_imp.g_varchar2_table(97) := 'FEFE668B628F10734B09388D00C45369B1D29D2DF5A99EC62C351230FEB19F91077FE29725D5EBFD4D793243E372FF7FFF0B32AEA61CC4AF532277804B38DC39D16107E83B6AE32D04C247000110BE3E25A21A0838DC074812996EDF0F75DF1A6EDF9E8F';
wwv_flow_imp.g_varchar2_table(98) := 'C907FE8FDF976D1FFD51D1E2E5D6BC7A5E27BB7B65FB3FF8847CE017FF58FA1EFE27F554D1B632C90EB37073127F6D739C86DB40209A4D2200A2D9EF447D9340494F06DF7C5DED29DED1552DD9D7697AA3A00D9FF84579FC17FF48763CF9C392E9ED173D';
wwv_flow_imp.g_varchar2_table(99) := '7C6FB998B3D736F154467AD64DCACE8FFE53F9C0CFFE0799FCB19F9758F780AF63AEE69CBE4CB15AFA6A1A02609504CF51258000886ACF13F70A01A735002B23002B96C1FB9318DF2EEBFFD9BF96C77EF3ABF2819FFB1DB9EB877E52261EFCB00CEF7C50';
wwv_flow_imp.g_varchar2_table(100) := 'FA36EE94F4C098748C6E90FE4DBB6564F71E9978E849B9EB477E5A1EFBA53F913DBFF25F64E2139F94E4C4CEE0057ED363A7BE73127F37ABE1290204A21A220220AA3D4FDC2B04AC95BFF67F620198FFB7F7FE668E65497AF22E19FD47FF5276FED4FF23';
wwv_flow_imp.g_varchar2_table(101) := 'F7FEECEFC9439FFC8C3CFE1B5F920FFEEAE7E5C15FFC53B9E77FFD6DD9F993FF5646BFFF2724B96E8BF8F9F23E71F9E3347AC355002E4162165A02B1D046466010F08080954879508B4FAB70523F3E75DBAD5BF14CB7243ABA6DCD9D467F6C0B92113202';
wwv_flow_imp.g_varchar2_table(102) := 'D10D070110DDBE8F7CE4151704E2611801701167184DB40010CBFE2B8E118030F63A31D542C0FEBFA3965AB0854010092805A07E8D9E5B69FFED736F7498CCF708A48627C5B2EC8739D807E03D54917E11E5E0110051EE7D627724104B21001C21F9D460';
wwv_flow_imp.g_varchar2_table(103) := '65FAC620001801F069C7E156CB0820005A869A868248406FB01344BFF159442FE0B48C53004EE33F500C3F81684788008876FF13BD81C08D838765B020CBCF0456466F0C23001CFEFDDC7BF8D60A0208805650A68D4012B01209914A3990BEE3B4881EBD';
wwv_flow_imp.g_varchar2_table(104) := '89259362FB8302B04513958CA8C7890088FA2780F8ED09AC1CFC394AD803F2798EEA3FD3F88DEE59FDF07914B80781A6114000340D2D15FB9E803A3AA85F5B37CBA59288610E59F8F135814A2127A552D1D647DDF7FA616B4046C809101E0280CF406409';
wwv_flow_imp.g_varchar2_table(105) := 'DCF8F2BFF1B72A047D9F00FDA89A49A2DF0994F3CB52D122CECE5143D7DB15211D026122800008536F128BE704F459A4E79552614B08548A79118380E3F8DF926EF06D2338268200E05310690296650E5F9F459A2DC8F52B81E2EC15A300883975BE5F03';
wwv_flow_imp.g_varchar2_table(106) := 'C32F0878440001E01148AA092781726E299C814520AAE2C28C1A00B0BF8A83E37F043E04B62192A109200034051E9125E03000200880E07E344AD905292ECDDB06E0D4F7B605C980404808200042D29184511F01A7B3C0726EB1BE8A29D57602C56573DF';
wwv_flow_imp.g_varchar2_table(107) := '591612A0ED9DD4260768F6060104C00D0EFC8D2801CB321F044AB96C44C9043FECD2B2FDD97FF0A3230208344E0001D038436A08308198F9F82FE5C27280A38BB6EBE58259BCC59D3A3FDAF8421C3DA1AD124000AC92E0399204E24E23000EC3C8918416';
wwv_flow_imp.g_varchar2_table(108) := '90A08B0EA3370907F117903071130275134000D48D8E826120E0741658CC9AE791C3C020AC311496178CA139F5BDB13099812580E3EF134000BCCF82571124907418062EA9834865692E8264821FB29378430004BF8F89A031020880C6F8513AE0041271';
wwv_flow_imp.g_varchar2_table(109) := 'F338704E6F2623DC322688DD5C54E2CDE43702C04427AC79C4752B0104C0AD34781D39024E0781A5CB67A462D84E3672C08212B0EAB3C2A279E426EEB0FE2328A1E22704EA258000A8971CE5424120E13005B03C3F2315C31DE5420121844154B20B5230';
wwv_flow_imp.g_varchar2_table(110) := '2D0254033F0E5D1F422A840481DB0920006EE7C1BB8811D06781A613C142A120DC0F20781F8AE2F54B523408377DF037F57BF022C66308D44E0001503B334A8488C05CAEA886F8ED03CA172B929F3E6F6F408E2F09E42F9D90B2E156C0E5B2C8F5E5A22F';
wwv_flow_imp.g_varchar2_table(111) := '7DC7A96611A0DE3B092000EE24C2FBC81058CC97647AB1E0186FFEDA45471B0CFC4560F9F26971DA07E0AAEAFBF95CC95F8EE30D045A480001D042D834E51F02FA8BFFC4F4B2144ACE2BFCB33397A59237EF2AE79FC8F0441358BAA2176FEA57F60FDDF7';
wwv_flow_imp.g_varchar2_table(112) := 'A76696654109417B2B72C2428038D6124000AC65424AC809CC658B72F67A56CACEC7FE15124BEA6C528AF995D7FC09068185E94BAE1CD55301A7AF65457F265C15C0080221228000085167128A33013DEC7FE67ACED599FF6A6DB3A7DE954AC979AA60D5';
wwv_flow_imp.g_varchar2_table(113) := '9EE736135047F5852B175C3B51544AF0EC6C4E16980E70CD2C7886785C8D0002A01A15D24249409FE59DBCB62C25F5855F4B80F9C5791104402DC8DA6A5B5E9E9362B1B6B9FDA29A0AD29F0D3D35D456E7691C022D24800068216C9A6A1F017D76775E9D';
wwv_flow_imp.g_varchar2_table(114) := 'E595CAB5FB502C95A412C6290075A65C518FDA89F8BB44697E5A4A7574B4D6857A6A480B457F478877B512C0BE3A010440752EA48688C052A124A766B292576779F58455D6BBCA5D39534F515F96C99F785D4EFFC77F2D6FFCE62764DF6FFEB89C52AFF3';
wwv_flow_imp.g_varchar2_table(115) := '67DEF1A5AFF53895BF70442A953A949E6A4C2F0CD453447AAA48BDE51702A12680000875F7129CBECEFFD4B56CCDC3FEB79253C77F29ACDC13E0D6D460BECE1E7F5D5EF9DD9F97936FBE24B3D3D3B2303D25A7D4EBD73EF549C99F7A3B9841DDE175EEF2';
wwv_flow_imp.g_varchar2_table(116) := '49A9A8519B3B925DBFD5534427D454D17C8E7D025C43F3B521CED9114000D891213DF00496F225395FE382BF6A41EB8B0596AF9E1729067F21E085673EA7C4D0DAB3E3FCD2A25C7EE5295163E7D510042A6D79EA8C54CAB5AD01B833403D3372567D76B4';
wwv_flow_imp.g_varchar2_table(117) := '80BC338FF710080B010440587A92386E23A087708FABB33837C3FE562C26C9445C6C7F940258BC744A2AB9255B934064A8A3DACCE9C3B6AE5EBF785A4AF3576CF38392B122D60CCEC63BBA442C71FCD1D301A7D5D491FE2C391A63E05B0238664F000160';
wwv_flow_imp.g_varchar2_table(118) := 'CF869C8012D0676D67F475FE6B4F74D74494E9C8C896879E90F55B7688E80DE2D758DC48B87AF40D29E7832D002AA5A254F47CC68D90D6FC5DB87446CA01173995A539599C318818D5C713DBEE96DDF73E28994E2504D650B83D41692639A9A690E6B944';
wwv_flow_imp.g_varchar2_table(119) := 'F07630BC0B0501044028BA91205609E8057FE7D4D06DBEA84EDB57136D9E93E90ED97AFF076570DD840CACDF221D5DBD369622CBD9BC14AF9CB2CD0F4646C5A471A4A4A638827E5540EEF47EC9E6EC376DEAEAE89481B149E999DC295BEE7B4452E9B463';
wwv_flow_imp.g_varchar2_table(120) := 'D7E93501E766B3C24880232A1F1AE0928940CC94491E048244409FA59D9CCEBADAE427954EC9AE479E90AEA1B195D1E04447B774F6F6DB86AB2F11CB5D3C6E9B4F863F08CC1FDD2BD9BCFD5A8DAEDE3E492653229625DDAAEF777EE023924826C5E9470B';
wwv_flow_imp.g_varchar2_table(121) := '4A3D12A0D79538D9920F81A010400004A5A7F0D348401FFCF5599ADED5CD68A832D3EA2C70FB231F918EBE21F5EEE6AF1593EEFE5BDEDF4CBEF569E1EC61A92CCFDF9AC46B9F11B87EEC4D35CD61EF544FFFE06DA3201D3D03B253094137D3017A24E0B4';
wwv_flow_imp.g_varchar2_table(122) := '9A5AE2DE01F67CFD96833F6602317336B910F03F013DEC7F66262BFA2CCDC9DBA43AF8EF78F871E9EA1B5C63DAE52000AE1E795D2AD98535E548F007814A6E51E6A6CC776EECEC1D58E36CD7C03A3515F4A824D39935797726E8CF98FEAC2D17CA7766F1';
wwv_flow_imp.g_varchar2_table(123) := '1E028123100B9CC7380C815B08E8057FFA3A7F7767FE1DB26BCF87D499FFF02D35BCFF32D9D9A3868713EF27DCF12ABBB420A5D9CB77A4F2D62F048A170E1BE7FF935DBDA2FBB89ABF5D83EB64D7A34FBA5A13A0AF0E383EBDCC9A806A207D9586334E04';
wwv_flow_imp.g_varchar2_table(124) := '10004E84C8F72D81457D9DFF6CCED59C7F3AD329DBF5B07F9533C0D500138984F4F4F4AEBE5DF3ACCFFE96CE1F59934E820F08544426DA27400000100049444154B227DF94A2E1FAFFAE9E3E89A53B6C9DED509F8DED7B3E2C1DDD3DB636AB19A57265E5';
wwv_flow_imp.g_varchar2_table(125) := '8E924C07AC12E13988046241741A9F21A00FFE7AB7367D5076A291ECEC52F3BCDF279DEA0060B28DE9856183D5470774393DCAB070F6885472CBFA2D0F3F11A854E4FA513545A384809D5BDDFD8362C51276D92BE95D6A1A68DBFD6A3A407D6656120C7F';
wwv_flow_imp.g_varchar2_table(126) := '72C58A9CBE9615A6030C90DA9845D3CE0462CE265840C05F04F4CD5ADC5EE7DFA1BEC8773EFC84647A875C05D1AD8682AD98FDA640D347F6496579D6555D18B58E40A598959973F65769C42C91EE8141570E75F48FC86E355594767189A016855A88EA9B';
wwv_flow_imp.g_varchar2_table(127) := '4DB9AA1C2308F8880002C0479D812BCE04960A2539A786FD5D9DF97774CAB6473F2AD5167ED9B594E91B92583269972D0B33D3529EBB629B4F467B0814A7CFC9FCA2FD464DC9645C3ABB7A5D3B97E9E9976D8F3C296917D301FA56C267D927C035DBD618';
wwv_flow_imp.g_varchar2_table(128) := 'D28A1B0208003794B0F105017DF0777B9D7F4777AFEC7EF449E9E8EAAEC9F778322D7AD4C0AE505ECDFD16A682BE21905D74014D57C3FED913AF4BA168BF323FD3D527717DFD7F0D21EA2B4576A8E980941A45722AA605E9C96BCB4C07388122DF570410';
wwv_flow_imp.g_varchar2_table(129) := '00BEEA0E9CB12390535FEE7A873F3DE46A67B39ADED9DD2DDB1E7A5C32DD7DAB49353D77F5DA6F0824EA60B378EE504DF561DC640295B2CC1DDD676CA4676854C4AAFDEBAE434D07EC50D301990EFBC58372F3A7A4F4C7D9EB59D19FD59B493CB58900CD';
wwv_flow_imp.g_varchar2_table(130) := 'BA2350FB7F84BB7AB1828067042AEAA0ABE7FC975D5C7B9DEAE892ED8F7E443AD4106EBD0E74F70F8965D997BE7EE6889467B91CD09E506B732AC59C5C3F75C0B6514B1DF8BB07466CF39D323AD56769DB9E0F4BC67085C86A1DFA337A612E276AA06835';
wwv_flow_imp.g_varchar2_table(131) := '896708F8960002C0B75D83639A803EF8EBF9D5A5BC3ABDD2098647674F8FECFEC09392EEA86DD8FFCE2A3BD5177DD27077C0E9334745CF39DF598EF7ED2150BC785416E6ED77688CABBE4CF50D35E49C5E47B2E3810FB8120173D9D2CA25824AB736D426';
wwv_flow_imp.g_varchar2_table(132) := '85EB254039B70410006E4961D716029717F232B354746CBB53CDF96F7DF00949D7B0D0CBAED24C67B774F5DB5F0EB89C2FC9E2D157ED8A93DE4A024A21CEED7FD638ECDED5D525C964BA61AFF49524DB1E784C329D1D8E755D5F2ECAD545FB7B12385680';
wwv_flow_imp.g_varchar2_table(133) := '01045A400001D002C834511F8119F5257A79DEFECE6EABB5A6BB7A64E7E3FF480DFBD737E7BF5ACF7BCF89B4740F98CF18678EBDC9D500EF016BDF8B4A212797DF78CE38E4DE3F3C2AFA32402FBC5C190978E4239272B1B8544F056821E045BBD4E19E00';
wwv_flow_imp.g_varchar2_table(134) := '96EE092000DCB3C2B28504F4422ABDA0CAA9C94C67A7EC78E4C3EA0C2FE9645A537EDFBA0D46FBE9D347A474F5B4D186CCE613285E3824D7AE4DDB36642512D237326E9B5F4F865E5CBA534D07A4D44891B1BC9A03D022406F1D6CB42313026D22800068';
wwv_flow_imp.g_varchar2_table(135) := '13789AB527A0BE37654A0DFDABD15D7B239563C593B2F9EE87A5438D00A8B79EFEA6BBFBA4ABBBCBB6CEE57C41168E300D600BA81519EA03B2F8CE73A2AFC3B76BAEAB7740D27D2376D975A777F48FC8E67B1E16CBB28C75E883BF1601FA336D3424D323';
wwv_flow_imp.g_varchar2_table(136) := '0254530B0104402DB4B06D0981F95C51F4F0BF5363DBEFDF233DA3EB9DCCEACA8FA92FF6E1898DB665CB65916BC7DE92F2EC94AD0D19CD25A087FFA7DE79D1D8C8E0BA099158DC68536F669F1A59D87CDF238EC5F534C062BEE4688701045A4D0001D06A';
wwv_flow_imp.g_varchar2_table(137) := 'E2B4E748E0D25C5ED4C99DD16EFD8EBBA57FDCFE006D2CEC32B37F6CA33A76D81F3CA6CE1C55D300675CD68699D7040AE70FC9CC15FBCB3113314BFA86C7BC6EF6B6FA8627B7CAD8E61DB7A5557B7375A1E0F899AE568EB4DA08605D1B0104406DBCB06E';
wwv_flow_imp.g_varchar2_table(138) := '32017DE6AFAFA536353334362EE3DBEF5126967A34EF37D5DD6F9C5EC865F3B274F495E63940CDF604D410CCBC1AFE377D567A060625DDDD6B5F87473993BB1F90BE75E691A8D9AC1ED5E2AA008F90538D470410001E81A49AC609E85BAC5E9CCB192B4A';
wwv_flow_imp.g_varchar2_table(139) := '643A65C3EE07D5DC6B6B3EBA43E393467F664EEC97F275FBB350636132EB26A037FFB972C02CBE062736B7E47362A929868D773F6C1C2DD2815E9ACF4BD969684B1BF2A89300C56A25D09A6FD15ABDC23E9204AE2D15442F9A32053FBE65A7243B9B7F56';
wwv_flow_imp.g_varchar2_table(140) := 'B7EA43EFD03A49A552AB6FD73C4F9F3D2985A9136BD249682E81E285C3727DEA826D23562221DDA366F1665BB88E8C4C8712A6DB771B4BEACFF6B48B3D2D8C959009010F09C43CAC8BAA205037816CB12C530E1BA7A4BBBA64647273DD6DD45350DF1DB0';
wwv_flow_imp.g_varchar2_table(141) := '77D07E4F8085A5255938F07C3D5553A65E026AF87FEEDDEF1837FFE9EBEB97543A536F0B75951BDABC5B12E9B4B1ACBEBA255FE29A0023A43A3329563B010440EDCC28D1040233EAECDF7439976E72C3AE0724EEC18E6EBA2EB70FCBB2A47F74C2D65C8F';
wwv_flow_imp.g_varchar2_table(142) := 'E8CE9C3DC6A640B684BCCFA814B232B5FF45E3A2BAE1B149EF1B76A8311E4FC8E4CADA147B43FD19D79F757B0B7220D03A020880D6B1A6250301BD48CA902D3DFD03D2B7AEF55FEADAA7EEA1715193C962F7337DFEB4142F1EB5CB26DD6302C50B8764FA';
wwv_flow_imp.g_varchar2_table(143) := 'D245DB5A531D1DD233D2DCD5FF768D0FADDF28BD0EBB48CE7349A01DBE06D2295A0F0104403DD428E329013D379A2BDA0F8B5A564CD66FDD29317536EE69C32E2B4B767449FFD088ADF5F2F292CCBEF92D91B2CFAFF5561C452C09F44FA920B36F7C4B8A';
wwv_flow_imp.g_varchar2_table(144) := '86DBEDF50C8E4AA2B3AF2D61C6126959B7699BB1ED42A96C9CBE30162613021E124000780893AAEA23B054301F38D33D7DD23D6C3F0C5F5FABB5951A5E6F587BA0B4CB85236F4BE9B2CF170356CAB505ED43EBD2DC1539B7F79B46CF060C5336C6821E65';
wwv_flow_imp.g_varchar2_table(145) := '768FAE9754DA7EE168A154113606F208F6CD6A78AA8F0002A03E6E94F288809E435FC89905409F1A52B512F65FA81EB962ACA67774529286055E3357A664E9DDE78C75F82353A9157F38529717F3EAEC7F76D9FE0651E97452BA0686A59D3F894452860C';
wwv_flow_imp.g_varchar2_table(146) := '53106E3EF3EDF49FB6A3430001109DBEF665A4053594EB7436D4D3E62F740D2E9E4C8A931F97DEFE9E5416AF6B731E4D2050599E970BAF7DCBB8F86F606C833AFBEE6842EBB5546949BFC3C6400BF992045B8AD5C2A3D9B6D45F2F010440BDE428E70981';
wwv_flow_imp.g_varchar2_table(147) := '829A0FD59700DA55964CC4A4B36FC02EBBA5E943935BC48AD9FFCB5CBD704696F63FD3529FA2D458EEF0F7645A3136C53C34B955C46AFF3A878E815189271362F7A385AFDEF8CA2E9F7408B48280FDB7592B5AA78DC81328A8F9503D246A07A2BB7F4852';
wwv_flow_imp.g_varchar2_table(148) := '990EBBEC96A6EBC565BD83F68B0173F9824CBDF16DA914EC87A85BEA70881AAB6417E4F22B4F89E9A0D9D937A8C4E2902FA28EA73292E9E8B6F7459DFEE795F8B53720C72D01ECEA278000A89F1D253D20A0CF844CD5740D8E8A15B33F933295F53A2FAE';
wwv_flow_imp.g_varchar2_table(149) := 'E67647369A57785F3A75540AC7F77ADD74E4EBCB9F7C5DCE1D7ADB968365C5647CF376DBFC766474F4F41A9BE5F86FC443660B0820005A009926EC09982EE712B124DDDDAF9EDA3FA42B377FFA46272469D8612EB7BC2C33AF7E4D98E0BD09CC83A74A5E';
wwv_flow_imp.g_varchar2_table(150) := '317DE369E336D15DFD83A2E7FF3D68CEB32AD29D3DC6BA4CA319C68264DE4280978D1088355298B210689480F14B501DF713C964A34D785A3E168BCBC436F39EEF178FEC97C2E9373D6D37CA95152F1D93B3AF7FD7886074E356B1E2FE18295A75349130';
wwv_flow_imp.g_varchar2_table(151) := 'FB6316BFABB5F00C81E6114000348F2D35BB20502AABC9501B3B4B8D00E861779BECB6250F4D6E934CA7FDBA84EBB3B332A737066A9B87E16A786EFF7362DA2B22D3D925BDC3E3BE0BDA49BC16980368B8CFA8A031020880C6F851BA410225D30A404B24';
wwv_flow_imp.g_varchar2_table(152) := 'A6E6DD1B6CC2F3E27175663762DA1848B53875E015295D39A55EF1DB0881D2D53372E18DE78D97FE8D6DDE619C9669A4FD46CAC693E6BD2B9CD6BF34D2366521E0860002C00D256C9A46A06CDC9CCEF2A50010F53338B1499286AB13AEE98D81B8245091';
wwv_flow_imp.g_varchar2_table(153) := '6AEC77F9E0F3323D65BFEFBF3EC80EEA4BFF1A6BA629A5E389A4A432F67724D43706621AA011F4946D940002A0518294AF9B801EFCAF1856CB59314B2C35E75E77034D2C98EAEA93759B76D8B6502855E4C2BE67452F60B33522C348A03C73412EEF7BDA';
wwv_flow_imp.g_varchar2_table(154) := '68333CB141F481D668D4A6CC583C2129C382D1B21AFD4200B4A97368768500026005037FDA41407DFF199B8D59FAE369196DDA9939BC61AB8865EFDF950B6765E9A5BF147EEA23B0F4CE7372FED431DBC2FA6A8CD14DFEBAF4EF5667B530B1E2F15B936E';
wwv_flow_imp.g_varchar2_table(155) := '7BAD34A26811705B226F5C13C0B07102FA1BB6F15AA801021124904CA56578FD46DBC88BA5B29C7BE96B52BE76DED6868CEA04F4FA89532F7C554C534483EB2624D3DD5FBD021FA426329D12330844BD11909308F64118B8106202088010772EA1359FC0';
wwv_flow_imp.g_varchar2_table(156) := 'BACDBB2516B3FF37BA7CF1BC5C7FF14BCD7724642DCCBFFE0D99BE64164E430E0B31DB8D2416B31F1DD2BEE983BF9E06D3AF79D44A007B2F08D87F7379513B754020E4043A7BFBA56F70D0364A7D95E3E9579E96D2C523B63664DC4EA078EE5D39F9D2D7';
wwv_flow_imp.g_varchar2_table(157) := '8D2BFF47C6277DB3EDEFEDDEF30E02C1218000084E5FE1A94F098C6FDE69F46C6E6E56A69FFF0BA30D993708540A39B9FEF25764F6DAF48D049BBFA38AB915E3EBCB064FE89309D01B02FC0779C3915A224CA073785CFA47C76D09E8A1DE93AF3E2B8553';
wwv_flow_imp.g_varchar2_table(158) := 'EC0E680BE96646E1F4DB7262AF79E57FEFC090740ED8DF94E966553C4100020E0410000E80C8868013012B9690C9ADE65180E55C512E3FF359A7AA229D5FC92ECAE517FE5296B2055B0E7A63A8C95DF7D9E693110502C4E8150104805724A927D2043A06';
wwv_flow_imp.g_varchar2_table(159) := 'D7C9BAC9CD4606E70FBE21D903DF35DA4439337F7CAF9CDBFF8A11C1D886CDD2A5581B8DC88400045C114000B8C28411049C085832B6F33E49A553B686CBF9925C785A8D02E839015BAB6866941766E4ECB73E27B942C916403C9D91918DFEBDEEDFD671';
wwv_flow_imp.g_varchar2_table(160) := '323C254065DE1188795715354120DA0452994E59BFD97C803A7BFC882CBFF6D56883AA12FDF2A117E4FCA9E35572DE4FDAB8F31E4975F5BE9FC02B0840A02102088086F0511802B71318DCB4533A7BFB6E4FBCE59D3EF93FF98DCF4925B7744B6AB45FEA';
wwv_flow_imp.g_varchar2_table(161) := '2D7FCF3DF379A9E86B266D50F4F4F5C9F006B3B8B2294A72A808108C970410005ED2A4AEC8138825D2B271D7FD62D8004EA6A6A664F1C52F449ED52A80B9D7BF21972E5E587DBBE6D98AC764C3AE07D6A49300010834460001D0183F4A43600D819E9171';
wwv_flow_imp.g_varchar2_table(162) := '199DDCB426FDD684A3DFFA2F529A3E776B52245F17CF1D9063CF7E599DFDDBDF1672746C42BA86ED2FB38C24B888064DD8DE12400078CB93DA20A00858B26EFBBD925067AEEA4DD5DFD9856539FBA5DF12D17302552DC29F58C92EC8B9A7FE4016E6666D';
wwv_flow_imp.g_varchar2_table(163) := '838D275332BE83CBFE6C01910181060820001A80475108D811487774CBC4A66D76D92BE9A70FBEA5A602BEB8F23A8A7FE65EFCA29C39F48E31F4C9ED7749B293857F464891C92450AF092000BC264A7D10B8496074EB5DD2D9D373F3DDDA277DF27FE46B';
wwv_flow_imp.g_varchar2_table(164) := '9F96E2A5636B33439E5238F5961CFFF65F49D970BBBF9EAE4E19DEB055F88100049A430001D01CAED40A01B1521DB27EEB6EE382C0D985AC5CF8CAEF8814F3912156C92DCBE9AFFEBEE87B24D8076DC9C4CEFB2496B0DF57C1BE2C396124404CDE134000';
wwv_flow_imp.g_varchar2_table(165) := '78CF941A21F01E81BEB10D32BC6EE2BDF7D55E9C3AF8A6CC7D4F4D0554AAE5862F6DF6B9CFC9B9E3878D818D4E4C48CFD826A30D99108040630410008D2AAFA4BA0000100049444154F1A334048C04AC78527A46CC02408F82EFFFCAA7A570CE3C1F6E6C';
wwv_flow_imp.g_varchar2_table(166) := '282099B913FBE4D877FFC671F163CFE0A81A39B10212156E369F002D34830002A01954A91302B710A8281170CBDBAA2F0BC5929CF9EAA7A4925DAC9A1F86C44A6E494EFFCDEFC9C2FC826338158BAF2647481840A04102FC97350890E210B023A037B63B';
wwv_flow_imp.g_varchar2_table(167) := '77F41D39F9D6CB7626B7A59F3FB25FAEBFF2D78E67C7B7150AD09B6B4F7F462E9E3EEECAE393EFBC21E78FBC2D15BD52D255098CC24C80D89A430001D01CAED41A71024535AE7FF6DDBD72F1E801D707742D180EFFAD9A0A38BB3F74F4F227DF9443DFF9';
wwv_flow_imp.g_varchar2_table(168) := 'AA3AA0BB0BAD5229CB856307E5CCC137A51CA10592EEE86005016F082000BCE1482D10788F40B1589063AFBD2053674EAAB4DA56F665F32539F5D41F4B65694E950DC7AF1EFA3FFA85DF9242365B734053A78EC891375F9142213A5749D40C29F40508B0';
wwv_flow_imp.g_varchar2_table(169) := '59041000CD224BBD9124B0343723075E7A46E6AF5EAC3BFEF387DE96ABCF7F41448D22D45D895F0AAA21FC4B7FF729B972E17CDD1ECD4F5D90C32F7F5B96E7ED770CACBB720A4220C204100011EE7C42F796C0C2F56939B2EF05C97970A03AF8F5CFC9C2';
wwv_flow_imp.g_varchar2_table(170) := 'DBCF78EB601B6A5BD8FB3772ECF9A71A6E591FFC0FBFF65D59B876B9E1BAA8205804F0B679041000CD634BCD1122307DE18C1C7AF959292C2F7912B53EF9DFFFC5DF96FC89D73DA9AF1D95E4CFBC23FBFFEA0FA5542C79D2BC667BF8D5E765FA123751F2';
wwv_flow_imp.g_varchar2_table(171) := '042895449E000220F21F0100344A60EAF8BB72F2ED57A4527677A01BEC4CCABA9E94F475248C4DE716E6E4C8977F478A57CF18EDFC98595EB826873EFBEB925B5E36BA97885932A6580C38B058ADA45C2AC98937BE27978E1F90B29A5E584DE739AC0488';
wwv_flow_imp.g_varchar2_table(172) := 'AB99041000CDA44BDDA126502915E4F4C137E4F49177D5C1BFEC1CAB2532DA9D940DFDE99583DEFADEB4C4D501D054F0EAD91372FEEB9F96CA5270E6BFF5A2BFE39FFB35B97665CA149A24E2966C1DEA5811431BFA332BCFC602AB991591B387F7CBB9C3';
wwv_flow_imp.g_varchar2_table(173) := '6F891604ABC93C430002B51188D5668E350420A009E4735939F6D65E993A7944C4C599A8A50EFE1BD5416E5C1DF47579FD48AA03E0A412033A4FBFB77B9C7CED59B9F2DCE74594E0B0B3F14DBA3A439FFAFA1FC9F9436F39BA34D997968EE48DAF20CD40';
wwv_flow_imp.g_varchar2_table(174) := '8F046C1AC8887EED5858195C3E71588EBEF192148A45F58EDF301220A6E612B8F1DFD7DC36A81D02A122B0BC382FC75E7D4EAEBB9C8BD607FA2D831919A832CCDD9F49C848774A8C3FEA8CF7E0373E2F8BFBBF6D346B7BA6124273AF7F5D0E3DF7378EAE';
wwv_flow_imp.g_varchar2_table(175) := '8CA891903E15FB9D86FD8AD1E61A44C0DCD47939BAF75959F260E1E59DBEF01E0261278000087B0F139FA704E6AF4DC981979E96C5397743F2E98425DB863AA4276D3FDF3FA604404F3A6EF4531D5BE59D2FFDAEE48EEF33DAB533337FFA2D79FB8BBF2D';
wwv_flow_imp.g_varchar2_table(176) := '15BDA391C1117DD67FEB48C89DA6BD4A18EC1AE994946277675EB5F78BD7AFC991D75F9485E9FA2FBDAC562F69ED2640FBCD268000683661EA0F0D81AB97CECB91BDDF9172DEDDA634FAA0BE431DC8D209F3BF991EF2DEA8CE7A530E07BCE5F93939F8A5';
wwv_flow_imp.g_varchar2_table(177) := 'FF20A52BA77DC7B43C3F2D6FFFD96F48319733FAA6D73CE8A17F352362B44B2B665A38F566CCC268B592C2E29C1CDEF792CC5CE60A8155263C43C08980F99BC9A934F91088000135022F178E1F9093AF7F4FCAFAFA3C1731EBE1ED2D831D12D7477717F6';
wwv_flow_imp.g_varchar2_table(178) := '89985E0D9F16F564B4BE7EE1B49CFADB4F4979F1BAD1AE9599FA0646C7FFFCD7656166DAB1D9756AE8BF33E5EEA09E8AC744AF091850D3028E152B83B2DE8171DF8B3275EA907AC76FD009E07FF30920009ACF9816024C401F544E1F7C4BCE1FD6FBF36B';
wwv_flow_imp.g_varchar2_table(179) := '29E01CCC786F4A360F665C2F665BAD511FE8F4E581ABEFED9ECFBEA90E72DFFE73A914CC67DBD5CB3B9D7B572F65975A29E4E5E2DFFF89B859F4A72F7F745CEF7047433125A0F4E888662AAE5CAFC8E9836FCBE977F7B9166B7734C95B08448600022032';
wwv_flow_imp.g_varchar2_table(180) := '5D4DA0B51228AA83DBF1FDAFC99593EECE28E3314BD6F7A56554CDE9D7DAD6AAFD70574AF4D48138FC1C7EFA8B32A54540CE7C9DFD6DD5583129DF96B0F68D3ADEAE4DB449A9E496E4EAB73F2B479EFB6B1B8BF793BBD459BFBEE2E1FD94DA5E69A67A34';
wwv_flow_imp.g_varchar2_table(181) := '408F943896AC5464EAF43139F9F65EC9738580232E7F1AE0552B0820005A419936024720B7382F075F7E46AE5F74B7098F3EF86FEC4FCB7057B2A1589586107DC6ABAF1C3055A48E7172F06B9F95535FF8B752BC7A56D4E9AEC9FC469E3ABA170D07C48A';
wwv_flow_imp.g_varchar2_table(182) := 'CA9798FD62C51B95A8BF6A1AA43477554E7EFE37E5DDAF7D4EB56D1E1949252CD1077F5727F0AA7ABBDFFE4C62654A40D76767736BFA35355D72F4956724B7B4706B32AF2100819B0410003741F00481550273572FC9A17DCF4B76DEDD1DF9F4D9EDCE91';
wwv_flow_imp.g_varchar2_table(183) := '0ED1ABD757EB68E4599FE5EA3D03F4F1D8A99ED3AF7D47F6FEFBFF452E7EE3D332FBF6B392BD70548A0B33525407E8DB1FD3529198640D77E4AB944A2BD7D4979617D6942FCC5C92ECB9C332FBE63372EEA94FC9CBFFEEA7E4CC1B2F38B9273A06BDC94F';
wwv_flow_imp.g_varchar2_table(184) := '26E1CD574D773A2EBB46BAA433E5AEBEA5D9EB7268EF73323773D5D1570CFC43004F5A43C0DD7F516B7CA11508B49DC0F5CBE7E4D85BAF487E61DE952FFD1D0975C69E9654DCDB7F257DA0D3D3096E9CD0BE1EFEFA9FCB1B9FFE3579F9B77E4A5EF8951F';
wwv_flow_imp.g_varchar2_table(185) := '91177EF513773C7E54BEFBF31F11A502C4EE47AF77D8FB5B3F29CFFFF2C7EE28FB09F9DEAFFFB8BCFCFFFD4FF2C67FFC0D39F6F417A4303F236E7EF4E63EDD6AF8DF8DAD5B1B3D4AA27710747B85407E69518EBFF65DB976A9FE3B12BAF50D3B08048980';
wwv_flow_imp.g_varchar2_table(186) := 'B7DF5A418A1C5F217007818B270EC9D17DDF93522E7B474EF5B77A519B1EAEF7FAE0BFDADA5067D2F17E01ABB66B9FF5B0FCAD8FB516E6945BCBEAD766EB6AB9FA5E077AEEBE5A5EA369FAEA0A7D95C590CB299762A12027DE7851A65CAEE768D43FCA37';
wwv_flow_imp.g_varchar2_table(187) := '4280B2AD22106B5543B40301BF1228A9396DBD60EC9C8BED6B57625093D9FAC0AFF7F4572F57929AF5475F33EFF64CB7593ED453AF1EC1D0BED753B69632BA0D3DCAE0A64CA552963387F6CBF1775F977289ED83DD30C326DC041000E1EE5FA273205028';
wwv_flow_imp.g_varchar2_table(188) := '96E4D49B2FC9D573271D2C6F64EB396DBD1A5D5FB27723A5B97F136ABC5B4F05E8036A735BF2AE763D3FBFB13F23DA77EF6AB5AF495F3AA91FF616EFE7681170EDF45139F1CEEB52CCD77319E5FB75F1AA3904A8B575041000AD634D4B3E23905D5A9043';
wwv_flow_imp.g_varchar2_table(189) := '2F7D4BCD0D9F73E5594CFDB7E8DDE9F46A7457053C32D2530C5B073B24082301FD1D8995AD8F9DAE62F008CD7BD5E85180EDC31DE2B6DD99F327E5D0DEEF483EBBF45E1DBC8040D408A8AFB4A8854CBC1010999B9E5A3900645DDE44269DB064FB50A7E8';
wwv_flow_imp.g_varchar2_table(190) := '15FFEDE07763E4A143267A53A285483B7C30B5A9CFF6F5663D7AC57F4C3B6B326E529EEE1BBD2EC0CD3E0ADA85E5B91939F8E2D3B234EBBC83A1B6E7D10A02B4D14A02088056D2A62D5F109899BA28C7D4B07F418D00B871A82713971DC39DA26F62E3C6';
wwv_flow_imp.g_varchar2_table(191) := 'BE5936314B56EE1CA80F72EDF6E5D618F581574F8BE8057FDAC75BF35AFD5A73D122C4AD08C86797E5E0ABCFCBEC950BAD7695F620D076020880B677010EB492C0E55347E4D8BE175CAFF41FED4ECAE6810E89B7FBC8760B247D59DDCE914ED9A51E7A83';
wwv_flow_imp.g_varchar2_table(192) := '1DBD12BE2B15533E2A232512D4DFE6FCAABA13714BF47A04DDA65E04B96BB453B6ABA1779DD69C466BAF554F036C19EA10DD776E4A97F33939A244C0E5D3C7DC9863D3440254DD5A02B1D636476B10680F814AB924E70EBC26670EBE2952293B3AA18FF7';
wwv_flow_imp.g_varchar2_table(193) := '7A61D9588FF30D7A1C2B6B92412619137DA9E0FADEB46C522265BB1AA5D8AE0E7C5B06332BF722D0F723D00FBD6E61CB5046F4658B62999DD107762D2EF475F6BAECEA43D7A9EBD936D8217A81DF846A53D79749F8F32B448739A67CD40B28DDCE489C79';
wwv_flow_imp.g_varchar2_table(194) := '779F9C3FF2B6944A2533247221101202FEFCEF0D095CC2F00701BDDAFBE89BAFC8C553C7D5C1DFF99AF6B8FAAF58BDBCCCEDC1A39D916A1F93EACC5C1F8CBB5271E9CD2444DF8D70F5D19D5669E984ACEB494A5A0767E3AC163D633DA995A90E3D84BE5A';
wwv_flow_imp.g_varchar2_table(195) := '5E3FEB3ABB5371D1A243B7A56D6DAAF14DB216017A6BE60DFD19D18CDC3876E1D84139FDEEEB522A16DC9863E329012A6B358158AB1BA43D08B492C0F2F2921CD9A7E6782F9D75D5ACDE677EDB50A70C7436B6A7BFABC65A6C14574741A70584C592B340';
wwv_flow_imp.g_varchar2_table(196) := '6AB1DB0D3737D091901D6A742415D792C0B9BAE97327E4D0ABDF959C61DB64E75AB08080FF09C4FCEF221E42A03E020B3357E4C88BDF94C51977ABBCF599B21EE6D60BC9EA6BD1DFA5D4F15F9CFEE1CBFA2E43FE0EA32EEF749F6E1DEA5819C17053C1D2';
wwv_flow_imp.g_varchar2_table(197) := 'CC5539B2F75999BD7AC98D39361E10A08AD61370FA3E68BD47B40881060994CB65B974F6A41C7EF505C9E7DC6DF6A2AFB1D707FF946188BC41B728DE6602E9446C65C16247CADDD75E76614E8EBDF1B25C3A7958CA65D605B4B9FB68BE0904DCFD2734A1';
wwv_flow_imp.g_varchar2_table(198) := '61AA848033814A4DD7BC97D5E8F5DCEC8C1C7CE55939BB7FAF948B79E72694C5487752B60C76A857FC869D405C0D83E84D957A327157A1960B39397BF04D39A2A60466AF5F13FD1973555019291DEA6ACD8932E55740D00E0208807650A74D57044AA592';
wwv_flow_imp.g_varchar2_table(199) := '542ACEF3B665A9C8E2DC7539F9D64B72F87BDF143D7CEBAA016534D19B9289DEB47AC56F54082462966811A0173C2A3DE02AECF9E92939AA84E5A9775E954597778A2C16F2A23FC3AE1AC008026D2080006803749A7449A05296F92BE7A5B4342BE5E539';
wwv_flow_imp.g_varchar2_table(200) := 'A92CEBE759C9CD5F933935377BE9CC093979E86D39B4EF6535DCFF5DB976E18CCB8A45F4F5EC5B06332B1BEBB82E8461A808E8CB3C370F645C8F32554A45993E7B428EECFD8EBCFBDA0B72EAF03B32A5A69A66AF5C90C2FCB494B3732B9FD14A76414A6A';
wwv_flow_imp.g_varchar2_table(201) := 'E460E1D229C92D2D868A59B382A1DEF61088B5A7595A858033818A1AD23FF1D6CB72F0A567E4F0CB4FABC73372E8C56F89DEBEF5C8ABDF91B3EA6CECEA8983B278F98C9472CBCE15DEB4D00BC236A92FFEDE4CE2660A4F5125A03F037A34405FDEE89641';
wwv_flow_imp.g_varchar2_table(202) := '31BB284B53E7E5CAF177E5B49A6A3AF6DAF372E0C51B9FCDC32FABE797BE2987BEFB9412A7FBA550E07242B75CB16B3D010440EB99D3620D042A6AD27539579085E582CCABC762AE248552454D0DD450C92DA6FA4E759BD57CBFBEA6FD96645E469880DE';
wwv_flow_imp.g_varchar2_table(203) := '3B410B422D0CEBC1A03EA292579FC9C56C71E533AA3FAB4BB962DD9FD17A7C087619BC6F17010440BBC8D36E4B09E8B95E3DE77B63A5BFF3BA82963A47636D279049C456F60AD0DB07EBCF4ADB1DC20108B4800002A0059069A23A017D18D6C3FCD573BD';
wwv_flow_imp.g_varchar2_table(204) := '4B4D27AC95455F7ACE3716E16F774B2C05553FD453955FCDC6B2ECF3AB140955920E7DBC37BDB2D5714A7D669A1D9CBE2221165DDCEFE1E545FB082000DAC79E969BFDE5A7EAD767743B47BA566E601375E0FA006762A01746724012E9EF48C8CEE14ED1';
wwv_flow_imp.g_varchar2_table(205) := 'DB083B3193067EB4304D34B381067CA36834082000A2D1CFBE8C521D9F25AD865EBD764E1FC8F4D9FE7D635DA2CFE838A8BD4FD8B4CF919E036723A41BACE2EA43A36F2474D76897E81B2425D4FB1B39DEFD4D2562928CC724DA3F44DF4E027CFADA499F';
wwv_flow_imp.g_varchar2_table(206) := 'B657CEB63CF96E556A229DB0446FEAA35775EBF9FE1867576B3E61FD1DD5EF71A0518D74A5443FAF2914E18464DC127D63A8CD839995BB2926D47BB1BC01A2EFA6086F6F589C6D9642000008C149444154524B7D041000F571A3944704F49DE6F40AEC01';
wwv_flow_imp.g_varchar2_table(207) := '35EC9A520770FD85E8F4D037B4D13776D17BF7EBB3B3C9FEB4EC1AE994DDA35D2B9BFAE833598FDC0B5D359AB3E63DD89990CE544C34F33EC55EEF930F37FBEEEE4AC56583FA9CDDBDAE4B76ABCF9A1E1D18EC4C8A4ED722216689387E6E958DE6DDAF78';
wwv_flow_imp.g_varchar2_table(208) := 'EB3D28B8124544F8692B0104405BF1D3B826A0AFC5DE3890113DDC7AFF78B7383DEE1BEB96BBD417B15ED1AFCFCE86D41771460DA7EABA783813D007A00DFD19D177C8D3CCF566381C8C9CB9690B750C5F99B61AEE4AAE0882EDC31DA245C17D6E3EB7CA';
wwv_flow_imp.g_varchar2_table(209) := '46F3D6024C7FE6757D3C20D04E02088076D2A76D08400002912540E0ED26800068770FD03E042000010840A00D0410006D804E9310800004A24E80F8DB4F0001D0FE3EC00308400002108040CB0920005A8E9C0621000108449D00F1FB810002C00FBD80';
wwv_flow_imp.g_varchar2_table(210) := '0F1080000420008116134000B41838CD41000210883A01E2F7070104803FFA012F200001084000022D25800068296E1A83000420107502C4EF17020800BFF4047E400002108000045A480001D042D8340501084020EA0488DF3F041000FEE90B3C810004';
wwv_flow_imp.g_varchar2_table(211) := '20000108B48C0002A065A8690802108040D40910BF9F082000FCD41BF80201084000021068110104408B40D30C04200081A813207E7F114000F8AB3FF006021080000420D0120208809660A61108400002512740FC7E238000F05B8FE00F042000010840';
wwv_flow_imp.g_varchar2_table(212) := 'A0050410002D804C1310800004A24E80F8FD470001E0BF3EC12308400002108040D30920009A8E980620000108449D00F1FB910002C08FBD824F1080000420008126134000341930D543000210883A01E2F7270104803FFB05AF200001084000024D2580';
wwv_flow_imp.g_varchar2_table(213) := '00682A5E2A87000420107502C4EF57020800BFF60C7E410002108000049A480001D044B8540D01084020EA0488DFBF041000FEED1B3C83000420000108348D0002A06968A91802108040D40910BF9F092000FCDC3BF806010840000210681201044093C0';
wwv_flow_imp.g_varchar2_table(214) := '522D04200081A813207E7F134000F8BB7FF00E021080000420D014020880A660A55208400002512740FC7E278000F07B0FE11F042000010840A0090410004D804A9510800004A24E80F8FD4F0001E0FF3EC24308400002108080E70410009E23A5420840';
wwv_flow_imp.g_varchar2_table(215) := '0002512740FC4120800008422FE123042000010840C0630208008F81521D04200081A81320FE6010400004A39FF012021080000420E029010480A738A90C02108040D409107F5008200082D253F809010840000210F0900002C04398540501084020EA04';
wwv_flow_imp.g_varchar2_table(216) := '883F38041000C1E92B3C8500042000010878460001E0194A2A82000420107502C41F2402088020F516BE420002108000043C228000F00824D540000210883A01E20F16010440B0FA0B6F210001084000029E1040007882914A20000108449D00F1078D00';
wwv_flow_imp.g_varchar2_table(217) := '0220683D86BF108000042000010F0820003C80481510800004A24E80F88347000110BC3EC36308400002108040C30410000D23A40208400002512740FC412480000862AFE133042000010840A0410208800601521C02108040D409107F3009200082D96F';
wwv_flow_imp.g_varchar2_table(218) := '780D01084000021068880002A0217C1486000420107502C41F54020880A0F61C7E430002108000041A20800068001E4521000108449D00F10797000220B87D87E710800004200081BA092000EA46474108400002512740FC412680000872EFE13B042000';
wwv_flow_imp.g_varchar2_table(219) := '010840A04E0208803AC1510C02108040D409107FB009200082DD7F780F010840000210A88B0002A02E6C1482000420107502C41F74020880A0F720FE43000210800004EA208000A8031A4520000108449D00F1079F000220F87D4804108000042000819A';
wwv_flow_imp.g_varchar2_table(220) := '0920006A46460108400002512740FC6120800008432F1203042000010840A0460208801A81610E01084020EA04883F1C041000E1E847A280000420000108D444000150132E8C21000108449D00F187850002202C3D491C108000042000811A0820006A80';
wwv_flow_imp.g_varchar2_table(221) := '852904200081A81320FEF010400084A72F8904021080000420E09A0002C0352A0C21000108449D00F187890002204CBD492C10800004200001970410002E41610601084020EA04883F5C041000E1EA4FA281000420000108B82280007085092308400002';
wwv_flow_imp.g_varchar2_table(222) := '512740FC61238000085B8F120F042000010840C0050104800B489840000210883A01E20F1F010440F8FA9488200001084000028E0410008E883080000420107502C41F4602088030F62A31410002108000041C0820001C00910D01084020EA04883F9C04';
wwv_flow_imp.g_varchar2_table(223) := '1000E1EC57A282000420000108180920008C78C884000420107502C41F56020880B0F62C71410002108000040C04100006386441000210883A01E20F2F01044078FB96C820000108400002B6041000B668C880000420107502C41F6602088030F72EB141';
wwv_flow_imp.g_varchar2_table(224) := '0002108000046C0820006CC0900C01084020EA04883FDC041000E1EE5FA28300042000010854258000A88A854408400002512740FC61278000087B0F131F042000010840A00A01044015282441000210883A01E20F3F010440F8FB980821000108400002';
wwv_flow_imp.g_varchar2_table(225) := '6B082000D620210102108040D409107F14082000A2D0CBC408010840000210B8830002E00E20BC85000420107502C41F0D02088068F43351420002108000046E238000B80D076F20000108449D00F147850002202A3D4D9C108000042000815B0820006E';
wwv_flow_imp.g_varchar2_table(226) := '81C14B08400002512740FCD1218000884E5F1329042000010840E03D020880F750F00202108040D409107F94082000A2D4DBC40A010840000210B84900017013044F10800004A24E80F8A345000110ADFE265A084000021080C00A0104C00A06FE400002';
wwv_flow_imp.g_varchar2_table(227) := '10883A01E28F1A010440D47A9C78210001084000028A00024041E01702108040D409107FF4082000A2D7E7440C0108400002101004001F0208400002912700802812400044B1D789190210800004224F000110F98F0000200081A81320FE6812400044B3';
wwv_flow_imp.g_varchar2_table(228) := 'DF891A0210800004224E000110F10F00E1430002512740FC51258000886ACF13370420000108449A000220D2DD4FF0108040D409107F74092000A2DBF7440E0108400002112680008870E7133A0420107502C41F6502088028F73EB14300021080406409';
wwv_flow_imp.g_varchar2_table(229) := '200022DBF5040E0108449D00F1479BC07F050000FFFF965B77C000000006494441540300E01EB89643D5B6ED0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(9292631949767705)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(9293952693767709)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return true;')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:K94FzTYWdjDQ6WIg6w48Or20nhyD_tWnqCuRh9rK4CU'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/shared_components/security/authorizations/es_administrador
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(9306266341865553)
,p_name=>'ES_ADMINISTRADOR'
,p_static_id=>'es-administrador'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'RETURN FLUJO_APROBACION_PKG.ES_ADMINISTRADOR(:APP_USER);')).to_clob
,p_version_scn=>'SH256:h9Ro4AmKn3TNGcpn6afk2frzIDVDaYcRL4sk7GrZS9I'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20260820175841Z')
,p_updated_on=>wwv_flow_imp.dz('20260820180016Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/shared_components/security/authorizations/es_aprobador
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(9305424670858281)
,p_name=>'ES_APROBADOR'
,p_static_id=>'es-aprobador'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'RETURN FLUJO_APROBACION_PKG.ES_APROBADOR(:APP_USER);')).to_clob
,p_version_scn=>'SH256:Z6vb9FdnHn3T2kCIFAwkkv3mKb3a6ww4VqK78M2NCZk'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20260820175728Z')
,p_updated_on=>wwv_flow_imp.dz('20260820180027Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/shared_components/security/authorizations/es_auditor
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(9305859246861106)
,p_name=>'ES_AUDITOR'
,p_static_id=>'es-auditor'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'RETURN FLUJO_APROBACION_PKG.ES_AUDITOR(:APP_USER);')).to_clob
,p_version_scn=>'SH256:N7ZFbGVxvlUjPWI48OS4cbluR5mbF8cPaRByhk4D0iQ'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20260820175757Z')
,p_updated_on=>wwv_flow_imp.dz('20260820180039Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/shared_components/security/authorizations/es_ejecutor
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(9305075961854769)
,p_name=>'ES_EJECUTOR'
,p_static_id=>'es-ejecutor'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'RETURN FLUJO_APROBACION_PKG.ES_EJECUTOR(:APP_USER);')).to_clob
,p_version_scn=>'SH256:u5jz3dM0CAW-XAij7xbEXkBoZw5YlihP8hVF0D2u-m4'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20260820175653Z')
,p_updated_on=>wwv_flow_imp.dz('20260820180102Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_settings
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/standard
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/parent
begin
null;
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(9294210329767713)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(9289138556767609)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20260820174222Z')
,p_updated_on=>wwv_flow_imp.dz('20260827083231Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10048379839703844)
,p_short_name=>unistr('Auditor\00EDa de ejecuciones')
,p_static_id=>unistr('auditor\00EDa-de-ejecuciones')
,p_link=>'f?p=&APP_ID.:80:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>80
,p_created_on=>wwv_flow_imp.dz('20260827083231Z')
,p_updated_on=>wwv_flow_imp.dz('20260827083231Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9326151028665774)
,p_short_name=>'Crear Rol'
,p_static_id=>'crear-rol'
,p_link=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10
,p_created_on=>wwv_flow_imp.dz('20260821071843Z')
,p_updated_on=>wwv_flow_imp.dz('20260821071843Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10025401427077890)
,p_short_name=>'Ejecutar solicitudes'
,p_static_id=>'ejecutar-solicitudes'
,p_link=>'f?p=&APP_ID.:70:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>70
,p_created_on=>wwv_flow_imp.dz('20260826222812Z')
,p_updated_on=>wwv_flow_imp.dz('20260826222812Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9289390942767612)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
,p_created_on=>wwv_flow_imp.dz('20260820174222Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174222Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9960661556085118)
,p_short_name=>'Mis solicitudes'
,p_static_id=>'mis-solicitudes'
,p_link=>'f?p=&APP_ID.:50:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>50
,p_created_on=>wwv_flow_imp.dz('20260826194244Z')
,p_updated_on=>wwv_flow_imp.dz('20260826194244Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9985002068187699)
,p_short_name=>'Solicitudes Pendientes'
,p_static_id=>'solicitudes-pendientes'
,p_link=>'f?p=&APP_ID.:60:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>60
,p_created_on=>wwv_flow_imp.dz('20260826195950Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195950Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbentry
begin
null;
end;
/
prompt --application/shared_components/user_interface/themes
begin
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(9290003675767626)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'26.1'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>2243014446517417
,p_default_page_template=>4073832297226169690
,p_default_dialog_template=>2101883943284197310
,p_error_template=>2102634289808461002
,p_printer_friendly_template=>4073832297226169690
,p_login_template=>2102634289808461002
,p_default_button_template=>4073839297780169708
,p_default_region_template=>4073835273271169698
,p_default_chart_template=>4073835273271169698
,p_default_form_template=>4073835273271169698
,p_default_reportr_template=>4073835273271169698
,p_default_wizard_template=>4073835273271169698
,p_default_menur_template=>2532939663579242476
,p_default_listr_template=>4073835273271169698
,p_default_irr_template=>2102002977963900996
,p_default_report_template=>2540130677583398057
,p_default_label_template=>1610598304472262251
,p_default_menu_template=>4073839682315169711
,p_default_list_template=>4073837480889169704
,p_default_top_nav_list_temp=>2528231041045349458
,p_default_side_nav_list_temp=>2469215554099805162
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>2127905476394690047
,p_default_dialogr_template=>4502917002193490937
,p_default_option_label=>1610598304472262251
,p_default_required_label=>1610598484065263269
,p_default_navbar_list_template=>2849019392706229583
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/26.1/')
,p_files_version=>64
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4073840274158169736,2000,'universal-theme',8842.261)
,p_version_scn=>'SH256:RQZ7_KKNFF7leXIrwskeQw4WaazlZwly2sNGWk8hwQo'
,p_version_scn_master=>'SH256:WOPVC8vP1TPWUxczh2dJ4mCZcNGSTzA1cn8DjR2oQjY'
,p_created_on=>wwv_flow_imp.dz('20260820174222Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174222Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/shared_components/user_interface/theme_style
begin
null;
end;
/
prompt --application/shared_components/user_interface/theme_files
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_opt_groups
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_options
begin
null;
end;
/
prompt --application/shared_components/globalization/language
begin
null;
end;
/
prompt --application/shared_components/globalization/translations
begin
null;
end;
/
prompt --application/shared_components/logic/build_options
begin
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(9288523288767595)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
,p_created_on=>wwv_flow_imp.dz('20260820174221Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174221Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/shared_components/globalization/messages
begin
null;
end;
/
prompt --application/shared_components/globalization/dyntranslations
begin
null;
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(9288850252767604)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
,p_created_on=>wwv_flow_imp.dz('20260820174222Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174222Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/user_interfaces/combined_files
begin
null;
end;
/
prompt --application/pages/page_00000
begin
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'Global Page'
,p_reload_on_submit=>null
,p_warn_on_unsaved_changes=>null
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
,p_created_on=>wwv_flow_imp.dz('20260820174222Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260820174222Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>unistr('Administraci\00F3n Segura Oracle')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260827091257Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9301898143767752)
,p_plug_name=>unistr('Administraci\00F3n Segura Oracle')
,p_static_id=>unistr('administraci\00F3n-segura-oracle')
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2675494171183407654
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10002865375376932)
,p_plug_name=>' New'
,p_static_id=>'new'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div style="text-align:center; padding:30px 20px;">',
'',
'    <h1>',
unistr('        Dise\00F1o e implementaci\00F3n de una aplicaci\00F3n de administraci\00F3n de bases de datos Oracle <br> mediante Oracle APEX, PL/SQL y Oracle Cloud Infrastructure.'),
'    </h1>',
'',
'    <h2 style="margin-top:25px;">',
'        Trabajo Fin de Grado',
'    </h2>',
'',
'    <p style="font-size:18px; margin-top:20px;">',
unistr('        Grado en Ingenier\00EDa Inform\00E1tica'),
'    </p>',
'',
'    <p style="font-size:18px;">',
'        Universidad Internacional Isabel I de Castilla',
'    </p>',
'',
'    <p style="font-size:18px; margin-top:25px;">',
unistr('        <strong>Rafael Monz\00F3 Saura</strong>'),
'    </p>',
'',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827090714Z')
,p_updated_on=>wwv_flow_imp.dz('20260827091257Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00010
begin
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>'Crear Rol'
,p_alias=>'CREAR-ROL'
,p_step_title=>'Crear Rol'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305075961854769)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260821071843Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260821085943Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9325576270665768)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9289138556767609)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20260821071843Z')
,p_updated_on=>wwv_flow_imp.dz('20260821071843Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9309820103993706)
,p_plug_name=>'Region 1'
,p_static_id=>'region-1'
,p_title=>unistr('Informaci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<strong>Operaci\00F3n:</strong> Crear rol<br>'),
'<strong>Usuario:</strong> &APP_USER.<br>',
'<strong>Estado inicial:</strong> Pendiente'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821072156Z')
,p_updated_on=>wwv_flow_imp.dz('20260821072357Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9310023010993708)
,p_plug_name=>'Region 2'
,p_static_id=>'region-2'
,p_title=>unistr('Descripci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('Esta operaci\00F3n permite solicitar la creaci\00F3n de un nuevo rol'),
'en la base de datos Oracle remota.',
unistr('La solicitud deber\00E1 ser aprobada antes de poder ejecutarse.<br>'),
'Parametros:<br>',
unistr('- Nombre del rol a crear, obligatorio, m\00E1xima longitud de 30.<br>'),
'- Observaciones : Opcional'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821072357Z')
,p_updated_on=>wwv_flow_imp.dz('20260821085943Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9310157433993709)
,p_plug_name=>'Region 3'
,p_static_id=>'region-3'
,p_title=>unistr('Par\00E1metros de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821072439Z')
,p_updated_on=>wwv_flow_imp.dz('20260821073012Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9310853480993716)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(9310157433993709)
,p_button_name=>'CANCELAR'
,p_static_id=>'cancelar'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancelar'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:10::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260821080026Z')
,p_updated_on=>wwv_flow_imp.dz('20260821083646Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9310939178993717)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(9310157433993709)
,p_button_name=>'SOLICITAR'
,p_static_id=>'solicitar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Solicitar'
,p_grid_new_row=>'N'
,p_grid_new_column=>'N'
,p_created_on=>wwv_flow_imp.dz('20260821080046Z')
,p_updated_on=>wwv_flow_imp.dz('20260821082832Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9310378560993711)
,p_name=>'P10_OBSERVACIONES'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(9310157433993709)
,p_prompt=>'Observaciones'
,p_placeholder=>unistr('Motivo o informaci\00F3n adicional de la solicitud')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>4000
,p_cHeight=>5
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'N',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821073012Z')
,p_updated_on=>wwv_flow_imp.dz('20260821082855Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9310229198993710)
,p_name=>'P10_ROL'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(9310157433993709)
,p_prompt=>'Nombre del rol'
,p_placeholder=>'Ej. ROL_LECTURA'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_colspan=>4
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821073012Z')
,p_updated_on=>wwv_flow_imp.dz('20260821081323Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9311110674993719)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Crear solicitud'
,p_static_id=>'crear-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_SOLICITUD_ID NUMBER;',
'    L_RESULTADO    VARCHAR2(30);',
'    L_MENSAJE      VARCHAR2(4000);',
'BEGIN',
'',
'    FLUJO_APROBACION_PKG.CREAR_SOLICITUD(',
'        P_TIPO_OPERACION      => ''CREAR_ROL'',',
'        P_PARAMETRO_1         => :P10_ROL,',
'        P_PARAMETRO_2         => NULL,',
'        P_PARAMETRO_3         => NULL,',
'        P_PARAMETRO_4         => NULL,',
'        P_OBSERVACIONES       => :P10_OBSERVACIONES,',
'        P_USUARIO_SOLICITANTE => :APP_USER,',
'        P_SOLICITUD_ID        => L_SOLICITUD_ID,',
'        P_RESULTADO           => L_RESULTADO,',
'        P_MENSAJE             => L_MENSAJE',
'    );',
'',
'    IF L_RESULTADO = ''OK'' THEN',
'',
'        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE :=',
'            ''Solicitud '' || L_SOLICITUD_ID ||',
'            '' creada correctamente.'';',
'',
'    ELSE',
'',
'        APEX_ERROR.ADD_ERROR(',
'            P_MESSAGE          => L_MENSAJE,',
'            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(9310939178993717)
,p_internal_uid=>9311110674993719
,p_created_on=>wwv_flow_imp.dz('20260821085002Z')
,p_updated_on=>wwv_flow_imp.dz('20260821085242Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00011
begin
wwv_flow_imp_page.create_page(
 p_id=>11
,p_name=>'Eliminar Rol'
,p_alias=>'ELIMINAR-ROL'
,p_step_title=>'Eliminar Rol'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305075961854769)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260821094933Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260821095153Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18648368219564470)
,p_plug_name=>'Region 1'
,p_static_id=>'region-1'
,p_title=>unistr('Informaci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<strong>Operaci\00F3n:</strong> Eliminar rol<br>'),
'<strong>Usuario:</strong> &APP_USER.<br>',
'<strong>Estado inicial:</strong> Pendiente'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821094933Z')
,p_updated_on=>wwv_flow_imp.dz('20260821095153Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18648571126564472)
,p_plug_name=>'Region 2'
,p_static_id=>'region-2'
,p_title=>unistr('Descripci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('Esta operaci\00F3n permite solicitar el borrado de un rol existente'),
'en la base de datos Oracle remota.',
unistr('La solicitud deber\00E1 ser aprobada antes de poder ejecutarse.<br>'),
'Parametros:<br>',
unistr('- Nombre del rol a borrar, obligatorio, m\00E1xima longitud de 30.<br>'),
'- Observaciones : Opcional'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821094933Z')
,p_updated_on=>wwv_flow_imp.dz('20260821095153Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18648705549564473)
,p_plug_name=>'Region 3'
,p_static_id=>'region-3'
,p_title=>unistr('Par\00E1metros de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821094933Z')
,p_updated_on=>wwv_flow_imp.dz('20260821094933Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9341271159570781)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(18648705549564473)
,p_button_name=>'CANCELAR'
,p_static_id=>'cancelar'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancelar'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:11::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260821094933Z')
,p_updated_on=>wwv_flow_imp.dz('20260821094933Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9341693695570782)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(18648705549564473)
,p_button_name=>'SOLICITAR'
,p_static_id=>'solicitar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Solicitar'
,p_grid_new_row=>'N'
,p_grid_new_column=>'N'
,p_created_on=>wwv_flow_imp.dz('20260821094933Z')
,p_updated_on=>wwv_flow_imp.dz('20260821094933Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18652454762564494)
,p_name=>'P11_OBSERVACIONES'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(18648705549564473)
,p_prompt=>'Observaciones'
,p_placeholder=>unistr('Motivo o informaci\00F3n adicional de la solicitud')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>4000
,p_cHeight=>5
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'N',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821094933Z')
,p_updated_on=>wwv_flow_imp.dz('20260821094933Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18652305400564493)
,p_name=>'P11_ROL'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18648705549564473)
,p_prompt=>'Nombre del rol'
,p_placeholder=>'Ej. ROL_LECTURA'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_colspan=>4
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821094933Z')
,p_updated_on=>wwv_flow_imp.dz('20260821094933Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9343181474570789)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Crear solicitud'
,p_static_id=>'crear-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_SOLICITUD_ID NUMBER;',
'    L_RESULTADO    VARCHAR2(30);',
'    L_MENSAJE      VARCHAR2(4000);',
'BEGIN',
'',
'    FLUJO_APROBACION_PKG.CREAR_SOLICITUD(',
'        P_TIPO_OPERACION      => ''ELIMINAR_ROL'',',
'        P_PARAMETRO_1         => :P11_ROL,',
'        P_PARAMETRO_2         => NULL,',
'        P_PARAMETRO_3         => NULL,',
'        P_PARAMETRO_4         => NULL,',
'        P_OBSERVACIONES       => :P11_OBSERVACIONES,',
'        P_USUARIO_SOLICITANTE => :APP_USER,',
'        P_SOLICITUD_ID        => L_SOLICITUD_ID,',
'        P_RESULTADO           => L_RESULTADO,',
'        P_MENSAJE             => L_MENSAJE',
'    );',
'',
'    IF L_RESULTADO = ''OK'' THEN',
'',
'        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE :=',
'            ''Solicitud '' || L_SOLICITUD_ID ||',
'            '' creada correctamente.'';',
'',
'    ELSE',
'',
'        APEX_ERROR.ADD_ERROR(',
'            P_MESSAGE          => L_MENSAJE,',
'            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(9341693695570782)
,p_internal_uid=>9343181474570789
,p_created_on=>wwv_flow_imp.dz('20260821094933Z')
,p_updated_on=>wwv_flow_imp.dz('20260821095153Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00020
begin
wwv_flow_imp_page.create_page(
 p_id=>20
,p_name=>'Crear Usuario'
,p_alias=>'CREAR-USUARIO'
,p_step_title=>'Crear Usuario'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305075961854769)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260821095616Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260821100114Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18654951108604711)
,p_plug_name=>'Region 1'
,p_static_id=>'region-1'
,p_title=>unistr('Informaci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<strong>Operaci\00F3n:</strong> Crear Usuario<br>'),
'<strong>Usuario:</strong> &APP_USER.<br>',
'<strong>Estado inicial:</strong> Pendiente'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821095616Z')
,p_updated_on=>wwv_flow_imp.dz('20260821095727Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18655154015604713)
,p_plug_name=>'Region 2'
,p_static_id=>'region-2'
,p_title=>unistr('Descripci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('Esta operaci\00F3n permite solicitar la creaci\00F3n de un nuevo usuario'),
'en la base de datos Oracle remota.',
unistr('La solicitud deber\00E1 ser aprobada antes de poder ejecutarse.<br>'),
'Parametros:<br>',
unistr('- Nombre del usuario a crear, obligatorio, m\00E1xima longitud de 30.<br>'),
'- Observaciones : Opcional'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821095616Z')
,p_updated_on=>wwv_flow_imp.dz('20260821095727Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18655288438604714)
,p_plug_name=>'Region 3'
,p_static_id=>'region-3'
,p_title=>unistr('Par\00E1metros de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821095616Z')
,p_updated_on=>wwv_flow_imp.dz('20260821095616Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9347879010611009)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(18655288438604714)
,p_button_name=>'CANCELAR'
,p_static_id=>'cancelar'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancelar'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:20::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260821095616Z')
,p_updated_on=>wwv_flow_imp.dz('20260821095616Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9348210627611009)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(18655288438604714)
,p_button_name=>'SOLICITAR'
,p_static_id=>'solicitar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Solicitar'
,p_grid_new_row=>'N'
,p_grid_new_column=>'N'
,p_created_on=>wwv_flow_imp.dz('20260821095616Z')
,p_updated_on=>wwv_flow_imp.dz('20260821095616Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18659071041604721)
,p_name=>'P20_OBSERVACIONES'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(18655288438604714)
,p_prompt=>'Observaciones'
,p_placeholder=>unistr('Motivo o informaci\00F3n adicional de la solicitud')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>4000
,p_cHeight=>5
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'N',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821095616Z')
,p_updated_on=>wwv_flow_imp.dz('20260821095616Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18658921679604720)
,p_name=>'P20_USUARIO'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18655288438604714)
,p_prompt=>'Nombre del usuario'
,p_placeholder=>'Ej. NOMBRE_USUARIO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_colspan=>4
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821095616Z')
,p_updated_on=>wwv_flow_imp.dz('20260821100114Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9349799569611011)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Crear solicitud'
,p_static_id=>'crear-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_SOLICITUD_ID NUMBER;',
'    L_RESULTADO    VARCHAR2(30);',
'    L_MENSAJE      VARCHAR2(4000);',
'BEGIN',
'',
'    FLUJO_APROBACION_PKG.CREAR_SOLICITUD(',
'        P_TIPO_OPERACION      => ''CREAR_USUARIO'',',
'        P_PARAMETRO_1         => :P20_USUARIO,',
'        P_PARAMETRO_2         => NULL,',
'        P_PARAMETRO_3         => NULL,',
'        P_PARAMETRO_4         => NULL,',
'        P_OBSERVACIONES       => :P20_OBSERVACIONES,',
'        P_USUARIO_SOLICITANTE => :APP_USER,',
'        P_SOLICITUD_ID        => L_SOLICITUD_ID,',
'        P_RESULTADO           => L_RESULTADO,',
'        P_MENSAJE             => L_MENSAJE',
'    );',
'',
'    IF L_RESULTADO = ''OK'' THEN',
'',
'        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE :=',
'            ''Solicitud '' || L_SOLICITUD_ID ||',
'            '' creada correctamente.'';',
'',
'    ELSE',
'',
'        APEX_ERROR.ADD_ERROR(',
'            P_MESSAGE          => L_MENSAJE,',
'            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(9348210627611009)
,p_internal_uid=>9349799569611011
,p_created_on=>wwv_flow_imp.dz('20260821095616Z')
,p_updated_on=>wwv_flow_imp.dz('20260821095813Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00021
begin
wwv_flow_imp_page.create_page(
 p_id=>21
,p_name=>'Eliminar Usuario'
,p_alias=>'ELIMINAR-USUARIO'
,p_step_title=>'Eliminar Usuario'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305075961854769)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260821100258Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260821100806Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(28001086202215675)
,p_plug_name=>'Region 1'
,p_static_id=>'region-1'
,p_title=>unistr('Informaci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<strong>Operaci\00F3n:</strong> Eliminar usuario<br>'),
'<strong>Usuario:</strong> &APP_USER.<br>',
'<strong>Estado inicial:</strong> Pendiente'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821100258Z')
,p_updated_on=>wwv_flow_imp.dz('20260821100337Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(28001289109215677)
,p_plug_name=>'Region 2'
,p_static_id=>'region-2'
,p_title=>unistr('Descripci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('Esta operaci\00F3n permite solicitar el borrado de un usuario existente'),
'en la base de datos Oracle remota.',
unistr('La solicitud deber\00E1 ser aprobada antes de poder ejecutarse.<br>'),
'Parametros:<br>',
unistr('- Nombre del usuario a borrar, obligatorio, m\00E1xima longitud de 30.<br>'),
'- Observaciones : Opcional'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821100258Z')
,p_updated_on=>wwv_flow_imp.dz('20260821100353Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(28001423532215678)
,p_plug_name=>'Region 3'
,p_static_id=>'region-3'
,p_title=>unistr('Par\00E1metros de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821100258Z')
,p_updated_on=>wwv_flow_imp.dz('20260821100258Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9354921571651208)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(28001423532215678)
,p_button_name=>'CANCELAR'
,p_static_id=>'cancelar'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancelar'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:21::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260821100258Z')
,p_updated_on=>wwv_flow_imp.dz('20260821100258Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9355300909651208)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(28001423532215678)
,p_button_name=>'SOLICITAR'
,p_static_id=>'solicitar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Solicitar'
,p_grid_new_row=>'N'
,p_grid_new_column=>'N'
,p_created_on=>wwv_flow_imp.dz('20260821100258Z')
,p_updated_on=>wwv_flow_imp.dz('20260821100258Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(28008186195215702)
,p_name=>'P21_OBSERVACIONES'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(28001423532215678)
,p_prompt=>'Observaciones'
,p_placeholder=>unistr('Motivo o informaci\00F3n adicional de la solicitud')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>4000
,p_cHeight=>5
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'N',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821100258Z')
,p_updated_on=>wwv_flow_imp.dz('20260821100258Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(28008036833215701)
,p_name=>'P21_USUARIO'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(28001423532215678)
,p_prompt=>'Nombre del usuario'
,p_placeholder=>'Ej. NOMBRE_USUARIO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_colspan=>4
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821100258Z')
,p_updated_on=>wwv_flow_imp.dz('20260821100806Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9356598259651209)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Crear solicitud'
,p_static_id=>'crear-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_SOLICITUD_ID NUMBER;',
'    L_RESULTADO    VARCHAR2(30);',
'    L_MENSAJE      VARCHAR2(4000);',
'BEGIN',
'',
'    FLUJO_APROBACION_PKG.CREAR_SOLICITUD(',
'        P_TIPO_OPERACION      => ''ELIMINAR_USUARIO'',',
'        P_PARAMETRO_1         => :P21_USUARIO,',
'        P_PARAMETRO_2         => NULL,',
'        P_PARAMETRO_3         => NULL,',
'        P_PARAMETRO_4         => NULL,',
'        P_OBSERVACIONES       => :P21_OBSERVACIONES,',
'        P_USUARIO_SOLICITANTE => :APP_USER,',
'        P_SOLICITUD_ID        => L_SOLICITUD_ID,',
'        P_RESULTADO           => L_RESULTADO,',
'        P_MENSAJE             => L_MENSAJE',
'    );',
'',
'    IF L_RESULTADO = ''OK'' THEN',
'',
'        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE :=',
'            ''Solicitud '' || L_SOLICITUD_ID ||',
'            '' creada correctamente.'';',
'',
'    ELSE',
'',
'        APEX_ERROR.ADD_ERROR(',
'            P_MESSAGE          => L_MENSAJE,',
'            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(9355300909651208)
,p_internal_uid=>9356598259651209
,p_created_on=>wwv_flow_imp.dz('20260821100258Z')
,p_updated_on=>wwv_flow_imp.dz('20260821100422Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00022
begin
wwv_flow_imp_page.create_page(
 p_id=>22
,p_name=>'Bloquear Usuario'
,p_alias=>'BLOQUEAR-USUARIO'
,p_step_title=>'Bloquear Usuario'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305075961854769)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260821100945Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260821101057Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(37359880175907659)
,p_plug_name=>'Region 1'
,p_static_id=>'region-1'
,p_title=>unistr('Informaci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<strong>Operaci\00F3n:</strong> Bloquear usuario<br>'),
'<strong>Usuario:</strong> &APP_USER.<br>',
'<strong>Estado inicial:</strong> Pendiente'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821100945Z')
,p_updated_on=>wwv_flow_imp.dz('20260821101034Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(37360083082907661)
,p_plug_name=>'Region 2'
,p_static_id=>'region-2'
,p_title=>unistr('Descripci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('Esta operaci\00F3n permite solicitar el bloqueo de un usuario existente'),
'en la base de datos Oracle remota.',
unistr('La solicitud deber\00E1 ser aprobada antes de poder ejecutarse.<br>'),
'Parametros:<br>',
unistr('- Nombre del usuario a bloquear, obligatorio, m\00E1xima longitud de 30.<br>'),
'- Observaciones : Opcional'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821100945Z')
,p_updated_on=>wwv_flow_imp.dz('20260821101034Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(37360217505907662)
,p_plug_name=>'Region 3'
,p_static_id=>'region-3'
,p_title=>unistr('Par\00E1metros de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821100945Z')
,p_updated_on=>wwv_flow_imp.dz('20260821100945Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9360954808691987)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(37360217505907662)
,p_button_name=>'CANCELAR'
,p_static_id=>'cancelar'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancelar'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:22::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260821100945Z')
,p_updated_on=>wwv_flow_imp.dz('20260821100945Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9361364101691988)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(37360217505907662)
,p_button_name=>'SOLICITAR'
,p_static_id=>'solicitar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Solicitar'
,p_grid_new_row=>'N'
,p_grid_new_column=>'N'
,p_created_on=>wwv_flow_imp.dz('20260821100945Z')
,p_updated_on=>wwv_flow_imp.dz('20260821100945Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(37369956749907690)
,p_name=>'P22_OBSERVACIONES'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(37360217505907662)
,p_prompt=>'Observaciones'
,p_placeholder=>unistr('Motivo o informaci\00F3n adicional de la solicitud')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>4000
,p_cHeight=>5
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'N',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821100945Z')
,p_updated_on=>wwv_flow_imp.dz('20260821100945Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(37369807387907689)
,p_name=>'P22_USUARIO'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(37360217505907662)
,p_prompt=>'Nombre del usuario'
,p_placeholder=>'Ej. NOMBRE_USUARIO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_colspan=>4
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821100945Z')
,p_updated_on=>wwv_flow_imp.dz('20260821100945Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9362550210691989)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Crear solicitud'
,p_static_id=>'crear-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_SOLICITUD_ID NUMBER;',
'    L_RESULTADO    VARCHAR2(30);',
'    L_MENSAJE      VARCHAR2(4000);',
'BEGIN',
'',
'    FLUJO_APROBACION_PKG.CREAR_SOLICITUD(',
'        P_TIPO_OPERACION      => ''BLOQUEAR_USUARIO'',',
'        P_PARAMETRO_1         => :P22_USUARIO,',
'        P_PARAMETRO_2         => NULL,',
'        P_PARAMETRO_3         => NULL,',
'        P_PARAMETRO_4         => NULL,',
'        P_OBSERVACIONES       => :P22_OBSERVACIONES,',
'        P_USUARIO_SOLICITANTE => :APP_USER,',
'        P_SOLICITUD_ID        => L_SOLICITUD_ID,',
'        P_RESULTADO           => L_RESULTADO,',
'        P_MENSAJE             => L_MENSAJE',
'    );',
'',
'    IF L_RESULTADO = ''OK'' THEN',
'',
'        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE :=',
'            ''Solicitud '' || L_SOLICITUD_ID ||',
'            '' creada correctamente.'';',
'',
'    ELSE',
'',
'        APEX_ERROR.ADD_ERROR(',
'            P_MESSAGE          => L_MENSAJE,',
'            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(9361364101691988)
,p_internal_uid=>9362550210691989
,p_created_on=>wwv_flow_imp.dz('20260821100945Z')
,p_updated_on=>wwv_flow_imp.dz('20260821101057Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00023
begin
wwv_flow_imp_page.create_page(
 p_id=>23
,p_name=>'Desbloquear Usuario'
,p_alias=>'DESBLOQUEAR-USUARIO'
,p_step_title=>'Desbloquear Usuario'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305075961854769)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260821101312Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260821101357Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(46724341467620357)
,p_plug_name=>'Region 1'
,p_static_id=>'region-1'
,p_title=>unistr('Informaci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<strong>Operaci\00F3n:</strong> Desbloquear usuario<br>'),
'<strong>Usuario:</strong> &APP_USER.<br>',
'<strong>Estado inicial:</strong> Pendiente'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821101312Z')
,p_updated_on=>wwv_flow_imp.dz('20260821101357Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(46724544374620359)
,p_plug_name=>'Region 2'
,p_static_id=>'region-2'
,p_title=>unistr('Descripci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('Esta operaci\00F3n permite solicitar el desbloqueo de un usuario existente'),
'en la base de datos Oracle remota.',
unistr('La solicitud deber\00E1 ser aprobada antes de poder ejecutarse.<br>'),
'Parametros:<br>',
unistr('- Nombre del usuario a desbloquear, obligatorio, m\00E1xima longitud de 30.<br>'),
'- Observaciones : Opcional'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821101312Z')
,p_updated_on=>wwv_flow_imp.dz('20260821101357Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(46724678797620360)
,p_plug_name=>'Region 3'
,p_static_id=>'region-3'
,p_title=>unistr('Par\00E1metros de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821101312Z')
,p_updated_on=>wwv_flow_imp.dz('20260821101312Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9366663357712701)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(46724678797620360)
,p_button_name=>'CANCELAR'
,p_static_id=>'cancelar'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancelar'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:23::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260821101312Z')
,p_updated_on=>wwv_flow_imp.dz('20260821101312Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9367092180712701)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(46724678797620360)
,p_button_name=>'SOLICITAR'
,p_static_id=>'solicitar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Solicitar'
,p_grid_new_row=>'N'
,p_grid_new_column=>'N'
,p_created_on=>wwv_flow_imp.dz('20260821101313Z')
,p_updated_on=>wwv_flow_imp.dz('20260821101313Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(46737311546620392)
,p_name=>'P23_OBSERVACIONES'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(46724678797620360)
,p_prompt=>'Observaciones'
,p_placeholder=>unistr('Motivo o informaci\00F3n adicional de la solicitud')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>4000
,p_cHeight=>5
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'N',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821101313Z')
,p_updated_on=>wwv_flow_imp.dz('20260821101313Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(46737162184620391)
,p_name=>'P23_USUARIO'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(46724678797620360)
,p_prompt=>'Nombre del usuario'
,p_placeholder=>'Ej. NOMBRE_USUARIO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_colspan=>4
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821101313Z')
,p_updated_on=>wwv_flow_imp.dz('20260821101313Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9368138566712702)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Crear solicitud'
,p_static_id=>'crear-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_SOLICITUD_ID NUMBER;',
'    L_RESULTADO    VARCHAR2(30);',
'    L_MENSAJE      VARCHAR2(4000);',
'BEGIN',
'',
'    FLUJO_APROBACION_PKG.CREAR_SOLICITUD(',
'        P_TIPO_OPERACION      => ''DESBLOQUEAR_USUARIO'',',
'        P_PARAMETRO_1         => :P23_USUARIO,',
'        P_PARAMETRO_2         => NULL,',
'        P_PARAMETRO_3         => NULL,',
'        P_PARAMETRO_4         => NULL,',
'        P_OBSERVACIONES       => :P23_OBSERVACIONES,',
'        P_USUARIO_SOLICITANTE => :APP_USER,',
'        P_SOLICITUD_ID        => L_SOLICITUD_ID,',
'        P_RESULTADO           => L_RESULTADO,',
'        P_MENSAJE             => L_MENSAJE',
'    );',
'',
'    IF L_RESULTADO = ''OK'' THEN',
'',
'        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE :=',
'            ''Solicitud '' || L_SOLICITUD_ID ||',
'            '' creada correctamente.'';',
'',
'    ELSE',
'',
'        APEX_ERROR.ADD_ERROR(',
'            P_MESSAGE          => L_MENSAJE,',
'            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(9367092180712701)
,p_internal_uid=>9368138566712702
,p_created_on=>wwv_flow_imp.dz('20260821101313Z')
,p_updated_on=>wwv_flow_imp.dz('20260821101330Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00030
begin
wwv_flow_imp_page.create_page(
 p_id=>30
,p_name=>'Asignar Rol Usuario'
,p_alias=>'ASIGNAR-ROL-USUARIO'
,p_step_title=>'Asignar Rol Usuario'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305075961854769)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260821101734Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260821102703Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(56094351481359180)
,p_plug_name=>'Region 1'
,p_static_id=>'region-1'
,p_title=>unistr('Informaci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<strong>Operaci\00F3n:</strong> Asignar Rol a Usuario<br>'),
'<strong>Usuario:</strong> &APP_USER.<br>',
'<strong>Estado inicial:</strong> Pendiente'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821101734Z')
,p_updated_on=>wwv_flow_imp.dz('20260821102147Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(56094554388359182)
,p_plug_name=>'Region 2'
,p_static_id=>'region-2'
,p_title=>unistr('Descripci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('Esta operaci\00F3n permite solicitar la asignaci\00F3n de un rol a un usuario existente'),
'en la base de datos Oracle remota.',
unistr('La solicitud deber\00E1 ser aprobada antes de poder ejecutarse.<br>'),
'Parametros:<br>',
unistr('- Nombre del rol, obligatorio, m\00E1xima longitud de 30.<br>'),
unistr('- Nombre del usuario, obligatorio, m\00E1xima longitud de 30.<br>'),
'- Observaciones : Opcional'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821101734Z')
,p_updated_on=>wwv_flow_imp.dz('20260821102147Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(56094688811359183)
,p_plug_name=>'Region 3'
,p_static_id=>'region-3'
,p_title=>unistr('Par\00E1metros de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821101734Z')
,p_updated_on=>wwv_flow_imp.dz('20260821101734Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9372215717738825)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(56094688811359183)
,p_button_name=>'CANCELAR'
,p_static_id=>'cancelar'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancelar'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:30::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260821101734Z')
,p_updated_on=>wwv_flow_imp.dz('20260821102148Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9372639101738826)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(56094688811359183)
,p_button_name=>'SOLICITAR'
,p_static_id=>'solicitar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Solicitar'
,p_grid_new_row=>'N'
,p_grid_new_column=>'N'
,p_created_on=>wwv_flow_imp.dz('20260821101734Z')
,p_updated_on=>wwv_flow_imp.dz('20260821102148Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(56110381846359218)
,p_name=>'P30_OBSERVACIONES'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(56094688811359183)
,p_prompt=>'Observaciones'
,p_placeholder=>unistr('Motivo o informaci\00F3n adicional de la solicitud')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>4000
,p_cHeight=>5
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'N',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821101734Z')
,p_updated_on=>wwv_flow_imp.dz('20260821102148Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9311232349993720)
,p_name=>'P30_ROL'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(56094688811359183)
,p_prompt=>'Nombre del rol'
,p_placeholder=>'Ej. NOMBRE_ROL'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_colspan=>4
,p_grid_column=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821102147Z')
,p_updated_on=>wwv_flow_imp.dz('20260821102703Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(56110232484359217)
,p_name=>'P30_USUARIO'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(56094688811359183)
,p_prompt=>'Nombre del usuario'
,p_placeholder=>'Ej. NOMBRE_USUARIO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_colspan=>4
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821101734Z')
,p_updated_on=>wwv_flow_imp.dz('20260821102147Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9373891562738827)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Crear solicitud'
,p_static_id=>'crear-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_SOLICITUD_ID NUMBER;',
'    L_RESULTADO    VARCHAR2(30);',
'    L_MENSAJE      VARCHAR2(4000);',
'BEGIN',
'',
'    FLUJO_APROBACION_PKG.CREAR_SOLICITUD(',
'        P_TIPO_OPERACION      => ''ASIGNAR_ROL_USUARIO'',',
'        P_PARAMETRO_1         => :P30_ROL,',
'        P_PARAMETRO_2         => :P30_USUARIO,',
'        P_PARAMETRO_3         => NULL,',
'        P_PARAMETRO_4         => NULL,',
'        P_OBSERVACIONES       => :P30_OBSERVACIONES,',
'        P_USUARIO_SOLICITANTE => :APP_USER,',
'        P_SOLICITUD_ID        => L_SOLICITUD_ID,',
'        P_RESULTADO           => L_RESULTADO,',
'        P_MENSAJE             => L_MENSAJE',
'    );',
'',
'    IF L_RESULTADO = ''OK'' THEN',
'',
'        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE :=',
'            ''Solicitud '' || L_SOLICITUD_ID ||',
'            '' creada correctamente.'';',
'',
'    ELSE',
'',
'        APEX_ERROR.ADD_ERROR(',
'            P_MESSAGE          => L_MENSAJE,',
'            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(9372639101738826)
,p_internal_uid=>9373891562738827
,p_created_on=>wwv_flow_imp.dz('20260821101734Z')
,p_updated_on=>wwv_flow_imp.dz('20260821102235Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00031
begin
wwv_flow_imp_page.create_page(
 p_id=>31
,p_name=>'Revocar Rol Usuario'
,p_alias=>'REVOCAR-ROL-USUARIO'
,p_step_title=>'Revocar Rol Usuario'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305075961854769)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260821114514Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260821114643Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(65472889684624078)
,p_plug_name=>'Region 1'
,p_static_id=>'region-1'
,p_title=>unistr('Informaci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<strong>Operaci\00F3n:</strong> Revocar Rol de Usuario<br>'),
'<strong>Usuario:</strong> &APP_USER.<br>',
'<strong>Estado inicial:</strong> Pendiente'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821114515Z')
,p_updated_on=>wwv_flow_imp.dz('20260821114608Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(65473092591624080)
,p_plug_name=>'Region 2'
,p_static_id=>'region-2'
,p_title=>unistr('Descripci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('Esta operaci\00F3n permite solicitar la revocaci\00F3n de un rol de un usuario existente'),
'en la base de datos Oracle remota.',
unistr('La solicitud deber\00E1 ser aprobada antes de poder ejecutarse.<br>'),
'Parametros:<br>',
unistr('- Nombre del rol, obligatorio, m\00E1xima longitud de 30.<br>'),
unistr('- Nombre del usuario, obligatorio, m\00E1xima longitud de 30.<br>'),
'- Observaciones : Opcional'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821114515Z')
,p_updated_on=>wwv_flow_imp.dz('20260821114608Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(65473227014624081)
,p_plug_name=>'Region 3'
,p_static_id=>'region-3'
,p_title=>unistr('Par\00E1metros de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821114515Z')
,p_updated_on=>wwv_flow_imp.dz('20260821114515Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9380622198264907)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(65473227014624081)
,p_button_name=>'CANCELAR'
,p_static_id=>'cancelar'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancelar'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:31::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260821114515Z')
,p_updated_on=>wwv_flow_imp.dz('20260821114515Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9381099760264907)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(65473227014624081)
,p_button_name=>'SOLICITAR'
,p_static_id=>'solicitar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Solicitar'
,p_grid_new_row=>'N'
,p_grid_new_column=>'N'
,p_created_on=>wwv_flow_imp.dz('20260821114515Z')
,p_updated_on=>wwv_flow_imp.dz('20260821114515Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(65491878867624125)
,p_name=>'P31_OBSERVACIONES'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(65473227014624081)
,p_prompt=>'Observaciones'
,p_placeholder=>unistr('Motivo o informaci\00F3n adicional de la solicitud')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>4000
,p_cHeight=>5
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'N',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821114515Z')
,p_updated_on=>wwv_flow_imp.dz('20260821114515Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18692729371258627)
,p_name=>'P31_ROL'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(65473227014624081)
,p_prompt=>'Nombre del rol'
,p_placeholder=>'Ej. NOMBRE_ROL'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_colspan=>4
,p_grid_column=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821114515Z')
,p_updated_on=>wwv_flow_imp.dz('20260821114515Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(65491729505624124)
,p_name=>'P31_USUARIO'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(65473227014624081)
,p_prompt=>'Nombre del usuario'
,p_placeholder=>'Ej. NOMBRE_USUARIO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_colspan=>4
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821114515Z')
,p_updated_on=>wwv_flow_imp.dz('20260821114515Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9382532218264911)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Crear solicitud'
,p_static_id=>'crear-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_SOLICITUD_ID NUMBER;',
'    L_RESULTADO    VARCHAR2(30);',
'    L_MENSAJE      VARCHAR2(4000);',
'BEGIN',
'',
'    FLUJO_APROBACION_PKG.CREAR_SOLICITUD(',
'        P_TIPO_OPERACION      => ''REVOCAR_ROL_USUARIO'',',
'        P_PARAMETRO_1         => :P31_ROL,',
'        P_PARAMETRO_2         => :P31_USUARIO,',
'        P_PARAMETRO_3         => NULL,',
'        P_PARAMETRO_4         => NULL,',
'        P_OBSERVACIONES       => :P31_OBSERVACIONES,',
'        P_USUARIO_SOLICITANTE => :APP_USER,',
'        P_SOLICITUD_ID        => L_SOLICITUD_ID,',
'        P_RESULTADO           => L_RESULTADO,',
'        P_MENSAJE             => L_MENSAJE',
'    );',
'',
'    IF L_RESULTADO = ''OK'' THEN',
'',
'        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE :=',
'            ''Solicitud '' || L_SOLICITUD_ID ||',
'            '' creada correctamente.'';',
'',
'    ELSE',
'',
'        APEX_ERROR.ADD_ERROR(',
'            P_MESSAGE          => L_MENSAJE,',
'            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(9381099760264907)
,p_internal_uid=>9382532218264911
,p_created_on=>wwv_flow_imp.dz('20260821114515Z')
,p_updated_on=>wwv_flow_imp.dz('20260821114643Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00032
begin
wwv_flow_imp_page.create_page(
 p_id=>32
,p_name=>'Asignar Rol Rol'
,p_alias=>'ASIGNAR-ROL-ROL'
,p_step_title=>'Asignar Rol Rol'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305075961854769)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260821115248Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260821121402Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(74857691364934302)
,p_plug_name=>'Region 1'
,p_static_id=>'region-1'
,p_title=>unistr('Informaci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<strong>Operaci\00F3n:</strong> Asignar Rol a Rol<br>'),
'<strong>Usuario:</strong> &APP_USER.<br>',
'<strong>Estado inicial:</strong> Pendiente'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821115248Z')
,p_updated_on=>wwv_flow_imp.dz('20260821120616Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(74857894271934304)
,p_plug_name=>'Region 2'
,p_static_id=>'region-2'
,p_title=>unistr('Descripci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('Esta operaci\00F3n permite solicitar la asignaci\00F3n de un rol a otro rol existente'),
'en la base de datos Oracle remota.',
unistr('La solicitud deber\00E1 ser aprobada antes de poder ejecutarse.<br>'),
'Parametros:<br>',
unistr('- Nombre del rol asignado, obligatorio, m\00E1xima longitud de 30.<br>'),
unistr('- Nombre del rol destino, obligatorio, m\00E1xima longitud de 30.<br>'),
'- Observaciones : Opcional'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821115248Z')
,p_updated_on=>wwv_flow_imp.dz('20260821121402Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(74858028694934305)
,p_plug_name=>'Region 3'
,p_static_id=>'region-3'
,p_title=>unistr('Par\00E1metros de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821115248Z')
,p_updated_on=>wwv_flow_imp.dz('20260821115248Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9387045339310227)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(74858028694934305)
,p_button_name=>'CANCELAR'
,p_static_id=>'cancelar'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancelar'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:32::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260821115248Z')
,p_updated_on=>wwv_flow_imp.dz('20260821115248Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9387476256310227)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(74858028694934305)
,p_button_name=>'SOLICITAR'
,p_static_id=>'solicitar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Solicitar'
,p_grid_new_row=>'N'
,p_grid_new_column=>'N'
,p_created_on=>wwv_flow_imp.dz('20260821115248Z')
,p_updated_on=>wwv_flow_imp.dz('20260821115248Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(74879707547934353)
,p_name=>'P32_OBSERVACIONES'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(74858028694934305)
,p_prompt=>'Observaciones'
,p_placeholder=>unistr('Motivo o informaci\00F3n adicional de la solicitud')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>4000
,p_cHeight=>5
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'N',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821115248Z')
,p_updated_on=>wwv_flow_imp.dz('20260821115248Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(74879558185934352)
,p_name=>'P32_ROL_DESTINO'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(74858028694934305)
,p_prompt=>'Nombre del rol destino'
,p_placeholder=>'Ej. NOMBRE_ROL_DESTINO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_colspan=>4
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821115248Z')
,p_updated_on=>wwv_flow_imp.dz('20260821115500Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(28080558051568855)
,p_name=>'P32_ROL_ORIGEN'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(74858028694934305)
,p_prompt=>'Nombre del rol asignado'
,p_placeholder=>'Ej. NOMBRE_ROL_ASIGNADO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_colspan=>4
,p_grid_column=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821115248Z')
,p_updated_on=>wwv_flow_imp.dz('20260821121326Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9388939478310230)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Crear solicitud'
,p_static_id=>'crear-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_SOLICITUD_ID NUMBER;',
'    L_RESULTADO    VARCHAR2(30);',
'    L_MENSAJE      VARCHAR2(4000);',
'BEGIN',
'',
'    FLUJO_APROBACION_PKG.CREAR_SOLICITUD(',
'        P_TIPO_OPERACION      => ''ASIGNAR_ROL_ROL'',',
'        P_PARAMETRO_1         => :P32_ROL_ORIGEN,',
'        P_PARAMETRO_2         => :P32_ROL_DESTINO,',
'        P_PARAMETRO_3         => NULL,',
'        P_PARAMETRO_4         => NULL,',
'        P_OBSERVACIONES       => :P32_OBSERVACIONES,',
'        P_USUARIO_SOLICITANTE => :APP_USER,',
'        P_SOLICITUD_ID        => L_SOLICITUD_ID,',
'        P_RESULTADO           => L_RESULTADO,',
'        P_MENSAJE             => L_MENSAJE',
'    );',
'',
'    IF L_RESULTADO = ''OK'' THEN',
'',
'        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE :=',
'            ''Solicitud '' || L_SOLICITUD_ID ||',
'            '' creada correctamente.'';',
'',
'    ELSE',
'',
'        APEX_ERROR.ADD_ERROR(',
'            P_MESSAGE          => L_MENSAJE,',
'            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(9387476256310227)
,p_internal_uid=>9388939478310230
,p_created_on=>wwv_flow_imp.dz('20260821115248Z')
,p_updated_on=>wwv_flow_imp.dz('20260821120109Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00033
begin
wwv_flow_imp_page.create_page(
 p_id=>33
,p_name=>'Revocar Rol Rol'
,p_alias=>'REVOCAR-ROL-ROL'
,p_step_title=>'Revocar Rol Rol'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305075961854769)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260821120858Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260821121109Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(84249128004341591)
,p_plug_name=>'Region 1'
,p_static_id=>'region-1'
,p_title=>unistr('Informaci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<strong>Operaci\00F3n:</strong> Revocar Rol de Rol<br>'),
'<strong>Usuario:</strong> &APP_USER.<br>',
'<strong>Estado inicial:</strong> Pendiente'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821120858Z')
,p_updated_on=>wwv_flow_imp.dz('20260821121005Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(84249330911341593)
,p_plug_name=>'Region 2'
,p_static_id=>'region-2'
,p_title=>unistr('Descripci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('Esta operaci\00F3n permite solicitar la revocaci\00F3n de un rol de un rol existente'),
'en la base de datos Oracle remota.',
unistr('La solicitud deber\00E1 ser aprobada antes de poder ejecutarse.<br>'),
'Parametros:<br>',
unistr('- Nombre del rol a revocar, obligatorio, m\00E1xima longitud de 30.<br>'),
unistr('- Nombre del rol destino, obligatorio, m\00E1xima longitud de 30.<br>'),
'- Observaciones : Opcional'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821120858Z')
,p_updated_on=>wwv_flow_imp.dz('20260821121005Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(84249465334341594)
,p_plug_name=>'Region 3'
,p_static_id=>'region-3'
,p_title=>unistr('Par\00E1metros de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821120858Z')
,p_updated_on=>wwv_flow_imp.dz('20260821120858Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9393626835407294)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(84249465334341594)
,p_button_name=>'CANCELAR'
,p_static_id=>'cancelar'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancelar'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:33::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260821120858Z')
,p_updated_on=>wwv_flow_imp.dz('20260821120858Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9394093409407295)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(84249465334341594)
,p_button_name=>'SOLICITAR'
,p_static_id=>'solicitar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Solicitar'
,p_grid_new_row=>'N'
,p_grid_new_column=>'N'
,p_created_on=>wwv_flow_imp.dz('20260821120858Z')
,p_updated_on=>wwv_flow_imp.dz('20260821120858Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(84274113051341648)
,p_name=>'P33_OBSERVACIONES'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(84249465334341594)
,p_prompt=>'Observaciones'
,p_placeholder=>unistr('Motivo o informaci\00F3n adicional de la solicitud')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>4000
,p_cHeight=>5
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'N',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821120858Z')
,p_updated_on=>wwv_flow_imp.dz('20260821120858Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(84273963689341647)
,p_name=>'P33_ROL_DESTINO'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(84249465334341594)
,p_prompt=>'Nombre del rol destino'
,p_placeholder=>'Ej. NOMBRE_ROL_DESTINO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_colspan=>4
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821120858Z')
,p_updated_on=>wwv_flow_imp.dz('20260821120858Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(37474963554976150)
,p_name=>'P33_ROL_ORIGEN'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(84249465334341594)
,p_prompt=>'Nombre del rol a revocar'
,p_placeholder=>'Ej. NOMBRE_ROL_REVOCAR'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_colspan=>4
,p_grid_column=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821120858Z')
,p_updated_on=>wwv_flow_imp.dz('20260821121043Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9395562405407298)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Crear solicitud'
,p_static_id=>'crear-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_SOLICITUD_ID NUMBER;',
'    L_RESULTADO    VARCHAR2(30);',
'    L_MENSAJE      VARCHAR2(4000);',
'BEGIN',
'',
'    FLUJO_APROBACION_PKG.CREAR_SOLICITUD(',
'        P_TIPO_OPERACION      => ''REVOCAR_ROL_ROL'',',
'        P_PARAMETRO_1         => :P33_ROL_ORIGEN,',
'        P_PARAMETRO_2         => :P33_ROL_DESTINO,',
'        P_PARAMETRO_3         => NULL,',
'        P_PARAMETRO_4         => NULL,',
'        P_OBSERVACIONES       => :P33_OBSERVACIONES,',
'        P_USUARIO_SOLICITANTE => :APP_USER,',
'        P_SOLICITUD_ID        => L_SOLICITUD_ID,',
'        P_RESULTADO           => L_RESULTADO,',
'        P_MENSAJE             => L_MENSAJE',
'    );',
'',
'    IF L_RESULTADO = ''OK'' THEN',
'',
'        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE :=',
'            ''Solicitud '' || L_SOLICITUD_ID ||',
'            '' creada correctamente.'';',
'',
'    ELSE',
'',
'        APEX_ERROR.ADD_ERROR(',
'            P_MESSAGE          => L_MENSAJE,',
'            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(9394093409407295)
,p_internal_uid=>9395562405407298
,p_created_on=>wwv_flow_imp.dz('20260821120858Z')
,p_updated_on=>wwv_flow_imp.dz('20260821121109Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00040
begin
wwv_flow_imp_page.create_page(
 p_id=>40
,p_name=>'Conceder Privilegio Objeto'
,p_alias=>'CONCEDER-PRIVILEGIO-OBJETO'
,p_step_title=>'Conceder Privilegio Objeto'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#region_privilegio {',
'    border: 1px solid #8f8f8f;',
'    border-radius: 4px;',
'}'))
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305075961854769)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260821122209Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260821165555Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(93647330833827991)
,p_plug_name=>'Region 1'
,p_static_id=>'region-1'
,p_title=>unistr('Informaci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<strong>Operaci\00F3n:</strong> Conceder Privilegio a Objeto<br>'),
'<strong>Usuario:</strong> &APP_USER.<br>',
'<strong>Estado inicial:</strong> Pendiente'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821122210Z')
,p_updated_on=>wwv_flow_imp.dz('20260821165256Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(93647533740827993)
,p_plug_name=>'Region 2'
,p_static_id=>'region-2'
,p_title=>unistr('Descripci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('Esta operaci\00F3n permite conceder un privilegio a un objeto en la base de datos Oracle remota.'),
unistr('La solicitud deber\00E1 ser aprobada antes de poder ejecutarse.<br>'),
'Parametros:<br>',
unistr('- Propietario del objeto, obligatorio, m\00E1xima longitud de 30.<br>'),
unistr('- Nombre del objeto, obligatorio, m\00E1xima longitud de 30.<br>'),
unistr('- Nombre del usuario/rol, obligatorio, m\00E1xima longitud de 30.<br>'),
'- Privilegio, seleccionar DELETE,INSERT,UPDATE,SELECT<br>',
'- Observaciones : Opcional'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821122210Z')
,p_updated_on=>wwv_flow_imp.dz('20260821165555Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(93647668163827994)
,p_plug_name=>'Region 3'
,p_static_id=>'region-3'
,p_title=>unistr('Par\00E1metros de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821122210Z')
,p_updated_on=>wwv_flow_imp.dz('20260821122210Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9311889911993726)
,p_plug_name=>'Privilegio'
,p_static_id=>'region_privilegio'
,p_title=>'Privilegio'
,p_parent_plug_id=>wwv_flow_imp.id(93647668163827994)
,p_region_template_options=>'t-Region--noPadding:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821162544Z')
,p_updated_on=>wwv_flow_imp.dz('20260821164610Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9400427279486405)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_imp.id(93647668163827994)
,p_button_name=>'CANCELAR'
,p_static_id=>'cancelar'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancelar'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:40::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260821122210Z')
,p_updated_on=>wwv_flow_imp.dz('20260821162544Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9400849517486405)
,p_button_sequence=>80
,p_button_plug_id=>wwv_flow_imp.id(93647668163827994)
,p_button_name=>'SOLICITAR'
,p_static_id=>'solicitar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Solicitar'
,p_grid_new_row=>'N'
,p_grid_new_column=>'N'
,p_created_on=>wwv_flow_imp.dz('20260821122210Z')
,p_updated_on=>wwv_flow_imp.dz('20260821162544Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(93675211937828052)
,p_name=>'P40_OBJETO'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(93647668163827994)
,p_prompt=>'Nombre del objeto'
,p_placeholder=>'Ej. NOMBRE_OBJETO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_colspan=>4
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821122210Z')
,p_updated_on=>wwv_flow_imp.dz('20260821122501Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(93675361299828053)
,p_name=>'P40_OBSERVACIONES'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(93647668163827994)
,p_prompt=>'Observaciones'
,p_placeholder=>unistr('Motivo o informaci\00F3n adicional de la solicitud')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>4000
,p_cHeight=>5
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'N',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821122210Z')
,p_updated_on=>wwv_flow_imp.dz('20260821162544Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9311441700993722)
,p_name=>'P40_PRIVILEGIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(9311889911993726)
,p_item_default=>'DELETE'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>'STATIC:SELECT;SELECT,INSERT;INSERT,DELETE;DELETE,UPDATE;UPDATE'
,p_tag_css_classes=>'u-margin-left-sm'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '4',
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821122854Z')
,p_updated_on=>wwv_flow_imp.dz('20260821163640Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(46876211803462555)
,p_name=>'P40_PROPIETARIO'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(93647668163827994)
,p_prompt=>'Nombre del propietario del objeto'
,p_placeholder=>'Ej. NOMBRE_PROPIETARIO_OBJETO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_colspan=>4
,p_grid_column=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821122210Z')
,p_updated_on=>wwv_flow_imp.dz('20260821122324Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9311364712993721)
,p_name=>'P40_USUARIO_ROL'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(93647668163827994)
,p_prompt=>'Usuario/Rol '
,p_placeholder=>'Ej. USUARIO_ROL'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821122501Z')
,p_updated_on=>wwv_flow_imp.dz('20260821122854Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9402366298486411)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Crear solicitud'
,p_static_id=>'crear-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_SOLICITUD_ID NUMBER;',
'    L_RESULTADO    VARCHAR2(30);',
'    L_MENSAJE      VARCHAR2(4000);',
'BEGIN',
'',
'   ',
'     FLUJO_APROBACION_PKG.CREAR_SOLICITUD(',
'        P_TIPO_OPERACION      => ''CONCEDER_PRIVILEGIO_OBJETO'',',
'        P_PARAMETRO_1         => :P40_PRIVILEGIO,',
'        P_PARAMETRO_2         => :P40_PROPIETARIO,',
'        P_PARAMETRO_3         => :P40_OBJETO,',
'        P_PARAMETRO_4         => :P40_USUARIO_ROL,',
'        P_OBSERVACIONES       => :P40_OBSERVACIONES,',
'        P_USUARIO_SOLICITANTE => :APP_USER,',
'        P_SOLICITUD_ID        => L_SOLICITUD_ID,',
'        P_RESULTADO           => L_RESULTADO,',
'        P_MENSAJE             => L_MENSAJE',
'    );',
'',
'    IF L_RESULTADO = ''OK'' THEN',
'',
'        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE :=',
'            ''Solicitud '' || L_SOLICITUD_ID ||',
'            '' creada correctamente.'';',
'',
'    ELSE',
'',
'        APEX_ERROR.ADD_ERROR(',
'            P_MESSAGE          => L_MENSAJE,',
'            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(9400849517486405)
,p_internal_uid=>9402366298486411
,p_created_on=>wwv_flow_imp.dz('20260821122210Z')
,p_updated_on=>wwv_flow_imp.dz('20260821165137Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00041
begin
wwv_flow_imp_page.create_page(
 p_id=>41
,p_name=>'Revocar Privilegio Objeto'
,p_alias=>'REVOCAR-PRIVILEGIO-OBJETO'
,p_step_title=>'Revocar Privilegio Objeto'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#region_privilegio {',
'    border: 1px solid #8f8f8f;',
'    border-radius: 4px;',
'}'))
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305075961854769)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260821165913Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260821170137Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(103212929646732020)
,p_plug_name=>'Region 1'
,p_static_id=>'region-1'
,p_title=>unistr('Informaci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<strong>Operaci\00F3n:</strong> Revocar Privilegio a Objeto<br>'),
'<strong>Usuario:</strong> &APP_USER.<br>',
'<strong>Estado inicial:</strong> Pendiente'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821165913Z')
,p_updated_on=>wwv_flow_imp.dz('20260821170014Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(103213132553732022)
,p_plug_name=>'Region 2'
,p_static_id=>'region-2'
,p_title=>unistr('Descripci\00F3n de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('Esta operaci\00F3n permite revocar un privilegio a un objeto en la base de datos Oracle remota.'),
unistr('La solicitud deber\00E1 ser aprobada antes de poder ejecutarse.<br>'),
'Parametros:<br>',
unistr('- Propietario del objeto, obligatorio, m\00E1xima longitud de 30.<br>'),
unistr('- Nombre del objeto, obligatorio, m\00E1xima longitud de 30.<br>'),
unistr('- Nombre del usuario/rol, obligatorio, m\00E1xima longitud de 30.<br>'),
'- Privilegio, seleccionar DELETE,INSERT,UPDATE,SELECT<br>',
'- Observaciones : Opcional'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821165913Z')
,p_updated_on=>wwv_flow_imp.dz('20260821170014Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(103213266976732023)
,p_plug_name=>'Region 3'
,p_static_id=>'region-3'
,p_title=>unistr('Par\00E1metros de la acci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821165913Z')
,p_updated_on=>wwv_flow_imp.dz('20260821165913Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18877488724897755)
,p_plug_name=>'Privilegio'
,p_static_id=>'region_privilegio'
,p_title=>'Privilegio'
,p_parent_plug_id=>wwv_flow_imp.id(103213266976732023)
,p_region_template_options=>'t-Region--noPadding:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821165913Z')
,p_updated_on=>wwv_flow_imp.dz('20260821165913Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9567713034904059)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_imp.id(103213266976732023)
,p_button_name=>'CANCELAR'
,p_static_id=>'cancelar'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancelar'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:41::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260821165913Z')
,p_updated_on=>wwv_flow_imp.dz('20260821165913Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9568100539904060)
,p_button_sequence=>80
,p_button_plug_id=>wwv_flow_imp.id(103213266976732023)
,p_button_name=>'SOLICITAR'
,p_static_id=>'solicitar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Solicitar'
,p_grid_new_row=>'N'
,p_grid_new_column=>'N'
,p_created_on=>wwv_flow_imp.dz('20260821165913Z')
,p_updated_on=>wwv_flow_imp.dz('20260821165913Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(103243759433732113)
,p_name=>'P41_OBJETO'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(103213266976732023)
,p_prompt=>'Nombre del objeto'
,p_placeholder=>'Ej. NOMBRE_OBJETO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_colspan=>4
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821165913Z')
,p_updated_on=>wwv_flow_imp.dz('20260821165913Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(103243908795732114)
,p_name=>'P41_OBSERVACIONES'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(103213266976732023)
,p_prompt=>'Observaciones'
,p_placeholder=>unistr('Motivo o informaci\00F3n adicional de la solicitud')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>4000
,p_cHeight=>5
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'N',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821165913Z')
,p_updated_on=>wwv_flow_imp.dz('20260821165913Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18881734146897787)
,p_name=>'P41_PRIVILEGIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18877488724897755)
,p_item_default=>'DELETE'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>'STATIC:SELECT;SELECT,INSERT;INSERT,DELETE;DELETE,UPDATE;UPDATE'
,p_tag_css_classes=>'u-margin-left-sm'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '4',
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821165913Z')
,p_updated_on=>wwv_flow_imp.dz('20260821165913Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(56444759299366616)
,p_name=>'P41_PROPIETARIO'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(103213266976732023)
,p_prompt=>'Nombre del propietario del objeto'
,p_placeholder=>'Ej. NOMBRE_PROPIETARIO_OBJETO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_colspan=>4
,p_grid_column=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821165913Z')
,p_updated_on=>wwv_flow_imp.dz('20260821165913Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18879912208897782)
,p_name=>'P41_USUARIO_ROL'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(103213266976732023)
,p_prompt=>'Usuario/Rol '
,p_placeholder=>'Ej. USUARIO_ROL'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260821165913Z')
,p_updated_on=>wwv_flow_imp.dz('20260821165913Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9570743275904080)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Crear solicitud'
,p_static_id=>'crear-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_SOLICITUD_ID NUMBER;',
'    L_RESULTADO    VARCHAR2(30);',
'    L_MENSAJE      VARCHAR2(4000);',
'BEGIN',
'',
'   ',
'     FLUJO_APROBACION_PKG.CREAR_SOLICITUD(',
'        P_TIPO_OPERACION      => ''REVOCAR_PRIVILEGIO_OBJETO'',',
'        P_PARAMETRO_1         => :P41_PRIVILEGIO,',
'        P_PARAMETRO_2         => :P41_PROPIETARIO,',
'        P_PARAMETRO_3         => :P41_OBJETO,',
'        P_PARAMETRO_4         => :P41_USUARIO_ROL,',
'        P_OBSERVACIONES       => :P41_OBSERVACIONES,',
'        P_USUARIO_SOLICITANTE => :APP_USER,',
'        P_SOLICITUD_ID        => L_SOLICITUD_ID,',
'        P_RESULTADO           => L_RESULTADO,',
'        P_MENSAJE             => L_MENSAJE',
'    );',
'',
'    IF L_RESULTADO = ''OK'' THEN',
'',
'        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE :=',
'            ''Solicitud '' || L_SOLICITUD_ID ||',
'            '' creada correctamente.'';',
'',
'    ELSE',
'',
'        APEX_ERROR.ADD_ERROR(',
'            P_MESSAGE          => L_MENSAJE,',
'            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(9568100539904060)
,p_internal_uid=>9570743275904080
,p_created_on=>wwv_flow_imp.dz('20260821165913Z')
,p_updated_on=>wwv_flow_imp.dz('20260821170137Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00050
begin
wwv_flow_imp_page.create_page(
 p_id=>50
,p_name=>'Mis solicitudes'
,p_alias=>'MIS-SOLICITUDES'
,p_step_title=>'Mis solicitudes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305075961854769)
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20260826194243Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260826195718Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'EXECUTOR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9960025489085110)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9289138556767609)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20260826194244Z')
,p_updated_on=>wwv_flow_imp.dz('20260826194244Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9960862164085307)
,p_plug_name=>'Mis solicitudes'
,p_static_id=>'mis-solicitudes'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    SOLICITUD_ID,',
'    FECHA_SOLICITUD,',
'    TIPO_OPERACION,',
'    PARAMETRO_1,',
'    PARAMETRO_2,',
'    PARAMETRO_3,',
'    PARAMETRO_4,',
'    ESTADO,',
'    USUARIO_APROBADOR,',
'    FECHA_APROBACION,',
'    USUARIO_EJECUTOR,',
'    FECHA_FIN_EJECUCION,',
'    RESULTADO_EJECUCION',
'FROM SOLICITUD',
'WHERE UPPER(USUARIO_SOLICITANTE) = UPPER(:APP_USER)',
'ORDER BY SOLICITUD_ID DESC'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20260826194246Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195718Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'EXECUTOR'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(9960957830085307)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>9960957830085307
,p_created_on=>wwv_flow_imp.dz('20260826194246Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195718Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'EXECUTOR'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9312928905993737)
,p_db_column_name=>'ESTADO'
,p_display_order=>110
,p_column_identifier=>'AA'
,p_column_label=>'Estado'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195049Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195049Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9313111706993739)
,p_db_column_name=>'FECHA_APROBACION'
,p_display_order=>130
,p_column_identifier=>'AC'
,p_column_label=>'Fecha Aprobacion'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195049Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195630Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9313597376993743)
,p_db_column_name=>'FECHA_FIN_EJECUCION'
,p_display_order=>170
,p_column_identifier=>'AE'
,p_column_label=>'Fecha Fin Ejecucion'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195049Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195630Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9312027590993728)
,p_db_column_name=>'FECHA_SOLICITUD'
,p_display_order=>20
,p_column_identifier=>'U'
,p_column_label=>'Fecha'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195049Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195458Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9312417476993732)
,p_db_column_name=>'PARAMETRO_1'
,p_display_order=>60
,p_column_identifier=>'W'
,p_column_label=>'Parametro 1'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195049Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195459Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9312543445993733)
,p_db_column_name=>'PARAMETRO_2'
,p_display_order=>70
,p_column_identifier=>'X'
,p_column_label=>'Parametro 2'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195049Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195049Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9312644060993734)
,p_db_column_name=>'PARAMETRO_3'
,p_display_order=>80
,p_column_identifier=>'Y'
,p_column_label=>'Parametro 3'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195049Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195630Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9312787470993735)
,p_db_column_name=>'PARAMETRO_4'
,p_display_order=>90
,p_column_identifier=>'Z'
,p_column_label=>'Parametro 4'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195049Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195630Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9313633695993744)
,p_db_column_name=>'RESULTADO_EJECUCION'
,p_display_order=>180
,p_column_identifier=>'AF'
,p_column_label=>'Resultado Ejecucion'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195049Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195049Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9311984520993727)
,p_db_column_name=>'SOLICITUD_ID'
,p_display_order=>10
,p_is_primary_key=>'Y'
,p_column_identifier=>'T'
,p_column_label=>'Solicitud'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195049Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195458Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9312316521993731)
,p_db_column_name=>'TIPO_OPERACION'
,p_display_order=>50
,p_column_identifier=>'V'
,p_column_label=>'Operacion'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195049Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195458Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9313093683993738)
,p_db_column_name=>'USUARIO_APROBADOR'
,p_display_order=>120
,p_column_identifier=>'AB'
,p_column_label=>'Aprobador'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195049Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195459Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9313326301993741)
,p_db_column_name=>'USUARIO_EJECUTOR'
,p_display_order=>150
,p_column_identifier=>'AD'
,p_column_label=>'Ejecutor'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195049Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195459Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(9982508641172539)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'SOLICITUD_ID:FECHA_SOLICITUD:TIPO_OPERACION:PARAMETRO_1:PARAMETRO_2:PARAMETRO_3:PARAMETRO_4:ESTADO:USUARIO_APROBADOR:FECHA_APROBACION:USUARIO_EJECUTOR:FECHA_FIN_EJECUCION:RESULTADO_EJECUCION'
,p_created_on=>wwv_flow_imp.dz('20260826195718Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195718Z')
,p_created_by=>'EXECUTOR'
,p_updated_by=>'EXECUTOR'
);
end;
/
prompt --application/pages/page_00060
begin
wwv_flow_imp_page.create_page(
 p_id=>60
,p_name=>'Solicitudes Pendientes'
,p_alias=>'SOLICITUDES-PENDIENTES'
,p_step_title=>'Solicitudes Pendientes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305424670858281)
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20260826195950Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260826215929Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9984480815187698)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9289138556767609)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20260826195950Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195950Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9985279765187817)
,p_plug_name=>'Solicitudes Pendientes'
,p_static_id=>'solicitudes-pendientes'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    SOLICITUD_ID,',
'    FECHA_SOLICITUD,',
'    USUARIO_SOLICITANTE,',
'    TIPO_OPERACION,',
'    PARAMETRO_1,',
'    PARAMETRO_2,',
'    PARAMETRO_3,',
'    PARAMETRO_4,',
'    OBSERVACIONES,',
'    ESTADO',
'FROM SOLICITUD',
'WHERE ESTADO = ''PENDIENTE''',
'ORDER BY SOLICITUD_ID DESC'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20260826195952Z')
,p_updated_on=>wwv_flow_imp.dz('20260826215929Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(9985356923187817)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>9985356923187817
,p_created_on=>wwv_flow_imp.dz('20260826195952Z')
,p_updated_on=>wwv_flow_imp.dz('20260826215929Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9990530432187925)
,p_db_column_name=>'ESTADO'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Estado'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195952Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195952Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9986912624187918)
,p_db_column_name=>'FECHA_SOLICITUD'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Fecha'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195952Z')
,p_updated_on=>wwv_flow_imp.dz('20260826200309Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9990193741187924)
,p_db_column_name=>'OBSERVACIONES'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Observaciones'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195952Z')
,p_updated_on=>wwv_flow_imp.dz('20260826200309Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9988556508187921)
,p_db_column_name=>'PARAMETRO_1'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Parametro 1'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195952Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195952Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9988926057187922)
,p_db_column_name=>'PARAMETRO_2'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Parametro 2'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195952Z')
,p_updated_on=>wwv_flow_imp.dz('20260826195952Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9989325172187923)
,p_db_column_name=>'PARAMETRO_3'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Parametro 3'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195952Z')
,p_updated_on=>wwv_flow_imp.dz('20260826200309Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9989720082187923)
,p_db_column_name=>'PARAMETRO_4'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Parametro 4'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195952Z')
,p_updated_on=>wwv_flow_imp.dz('20260826200309Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9986537972187916)
,p_db_column_name=>'SOLICITUD_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Solicitud'
,p_column_link=>'f?p=&APP_ID.:61:&SESSION.::&DEBUG.:61:P61_SOLICITUD_ID:#SOLICITUD_ID#'
,p_column_linktext=>'#SOLICITUD_ID#'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195952Z')
,p_updated_on=>wwv_flow_imp.dz('20260826215929Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9988197176187920)
,p_db_column_name=>'TIPO_OPERACION'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Operacion'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195952Z')
,p_updated_on=>wwv_flow_imp.dz('20260826200309Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(9987331555187918)
,p_db_column_name=>'USUARIO_SOLICITANTE'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Solicitante'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826195952Z')
,p_updated_on=>wwv_flow_imp.dz('20260826200309Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(10017222033648385)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'SOLICITUD_ID:FECHA_SOLICITUD:USUARIO_SOLICITANTE:TIPO_OPERACION:PARAMETRO_1:PARAMETRO_2:PARAMETRO_3:PARAMETRO_4:OBSERVACIONES:ESTADO'
,p_created_on=>wwv_flow_imp.dz('20260826211636Z')
,p_updated_on=>wwv_flow_imp.dz('20260826211636Z')
,p_created_by=>'ADMIN_APEX'
,p_updated_by=>'ADMIN_APEX'
);
end;
/
prompt --application/pages/page_00061
begin
wwv_flow_imp_page.create_page(
 p_id=>61
,p_name=>'Revisar solicitud'
,p_alias=>'REVISAR-SOLICITUD'
,p_step_title=>'Revisar solicitud'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305424670858281)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260826202455Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260826222039Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9313890155993746)
,p_plug_name=>'Detalle de la solicitud'
,p_static_id=>'detalle-de-la-solicitud'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260826203614Z')
,p_updated_on=>wwv_flow_imp.dz('20260826203614Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10000673322376910)
,p_button_sequence=>150
,p_button_plug_id=>wwv_flow_imp.id(9313890155993746)
,p_button_name=>'P61_BT_ACEPTAR'
,p_static_id=>'p61-bt-aceptar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'ACEPTAR'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260826204146Z')
,p_updated_on=>wwv_flow_imp.dz('20260826205538Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10000529251376909)
,p_button_sequence=>140
,p_button_plug_id=>wwv_flow_imp.id(9313890155993746)
,p_button_name=>'P61_BT_RECHAZAR'
,p_static_id=>'p61-bt-rechazar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'RECHAZAR'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260826204146Z')
,p_updated_on=>wwv_flow_imp.dz('20260826205538Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10000493930376908)
,p_button_sequence=>130
,p_button_plug_id=>wwv_flow_imp.id(9313890155993746)
,p_button_name=>'P61_BT_VOLVER'
,p_static_id=>'p61-bt-volver'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'VOLVER'
,p_button_redirect_url=>'f?p=&APP_ID.:60:&SESSION.::&DEBUG.:::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260826204145Z')
,p_updated_on=>wwv_flow_imp.dz('20260826205538Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(10001184580376915)
,p_branch_name=>'Volver a solicitudes pendientes'
,p_branch_action=>'f?p=&APP_ID.:60:&SESSION.::&DEBUG.:60,61::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20260826222039Z')
,p_updated_on=>wwv_flow_imp.dz('20260826222039Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10000293090376906)
,p_name=>'P61_ESTADO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(9313890155993746)
,p_prompt=>'Estado'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260826203614Z')
,p_updated_on=>wwv_flow_imp.dz('20260826210142Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9314055536993748)
,p_name=>'P61_FECHA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(9313890155993746)
,p_prompt=>'Fecha solicitud'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_grid_column=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260826203614Z')
,p_updated_on=>wwv_flow_imp.dz('20260826205828Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10000108565376905)
,p_name=>'P61_OBSERVACIONES'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(9313890155993746)
,p_prompt=>'Observaciones'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>12
,p_grid_column=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260826203614Z')
,p_updated_on=>wwv_flow_imp.dz('20260826205538Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10000347242376907)
,p_name=>'P61_OBSERVACIONES_APROBACION'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(9313890155993746)
,p_prompt=>'Observaciones Aprobacion/Rechazo'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>4000
,p_colspan=>12
,p_grid_column=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260826203614Z')
,p_updated_on=>wwv_flow_imp.dz('20260826205538Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9314285889993750)
,p_name=>'P61_OPERACION'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(9313890155993746)
,p_prompt=>'Operacion'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>6
,p_grid_column=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260826203614Z')
,p_updated_on=>wwv_flow_imp.dz('20260826205538Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9999778334376901)
,p_name=>'P61_PARAMETRO_1'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(9313890155993746)
,p_prompt=>'Parametro 1'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>6
,p_grid_column=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260826203614Z')
,p_updated_on=>wwv_flow_imp.dz('20260826205538Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9999850635376902)
,p_name=>'P61_PARAMETRO_2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(9313890155993746)
,p_prompt=>'Parametro 2'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260826203614Z')
,p_updated_on=>wwv_flow_imp.dz('20260826210143Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9999980026376903)
,p_name=>'P61_PARAMETRO_3'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(9313890155993746)
,p_prompt=>'Parametro 3'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260826203614Z')
,p_updated_on=>wwv_flow_imp.dz('20260826210143Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10000075882376904)
,p_name=>'P61_PARAMETRO_4'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(9313890155993746)
,p_prompt=>'Parametro 4'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260826203614Z')
,p_updated_on=>wwv_flow_imp.dz('20260826210208Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9314176726993749)
,p_name=>'P61_SOLICITANTE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(9313890155993746)
,p_prompt=>'Solicitante'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260826203614Z')
,p_updated_on=>wwv_flow_imp.dz('20260826205828Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9313979588993747)
,p_name=>'P61_SOLICITUD_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(9313890155993746)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260826203614Z')
,p_updated_on=>wwv_flow_imp.dz('20260826203614Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(10001071086376914)
,p_validation_name=>'Motivo obligatorio al rechazar'
,p_static_id=>'motivo-obligatorio-al-rechazar'
,p_validation_sequence=>10
,p_validation=>'P61_OBSERVACIONES_APROBACION'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Debe indicar el motivo del rechazo.'
,p_when_button_pressed=>wwv_flow_imp.id(10000529251376909)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20260826222039Z')
,p_updated_on=>wwv_flow_imp.dz('20260826222039Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10000848298376912)
,p_process_sequence=>10
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Aprobar solicitud'
,p_static_id=>'aprobar-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_RESULTADO VARCHAR2(30);',
'    L_MENSAJE   VARCHAR2(4000);',
'BEGIN',
'',
'    FLUJO_APROBACION_PKG.APROBAR_SOLICITUD(',
'        P_SOLICITUD_ID      => :P61_SOLICITUD_ID,',
'        P_USUARIO_APROBADOR => :APP_USER,',
'        P_OBSERVACIONES     => :P61_OBSERVACIONES_APROBACION,',
'        P_RESULTADO         => L_RESULTADO,',
'        P_MENSAJE           => L_MENSAJE',
'    );',
'',
'    IF L_RESULTADO = ''OK'' THEN',
'        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE := L_MENSAJE;',
'    ELSE',
'        APEX_ERROR.ADD_ERROR(',
'            P_MESSAGE          => L_MENSAJE,',
'            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(10000673322376910)
,p_internal_uid=>10000848298376912
,p_created_on=>wwv_flow_imp.dz('20260826221208Z')
,p_updated_on=>wwv_flow_imp.dz('20260826221208Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10000736751376911)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cargar solicitud'
,p_static_id=>'cargar-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_SOLICITUD_ID  NUMBER;',
'',
'    L_FECHA         VARCHAR2(20);',
'    L_SOLICITANTE   VARCHAR2(255);',
'    L_OPERACION     VARCHAR2(50);',
'    L_PARAMETRO_1   VARCHAR2(255);',
'    L_PARAMETRO_2   VARCHAR2(255);',
'    L_PARAMETRO_3   VARCHAR2(255);',
'    L_PARAMETRO_4   VARCHAR2(255);',
'    L_OBSERVACIONES VARCHAR2(4000);',
'    L_ESTADO        VARCHAR2(30);',
'BEGIN',
'',
'    ------------------------------------------------------------',
'    -- VALIDAR ID',
'    ------------------------------------------------------------',
'    IF :P61_SOLICITUD_ID IS NULL',
'       OR NOT REGEXP_LIKE(',
'            TRIM(:P61_SOLICITUD_ID),',
'            ''^[0-9]+$''',
'       )',
'    THEN',
'        RAISE_APPLICATION_ERROR(',
'            -20001,',
unistr('            ''ID de solicitud no v\00E1lido: ['''),
'            || :P61_SOLICITUD_ID || '']''',
'        );',
'    END IF;',
'',
'    L_SOLICITUD_ID :=',
'        TO_NUMBER(TRIM(:P61_SOLICITUD_ID));',
'',
'    ------------------------------------------------------------',
'    -- RECUPERAR SOLICITUD',
'    ------------------------------------------------------------',
'    SELECT',
'        TO_CHAR(',
'            FECHA_SOLICITUD,',
'            ''DD/MM/YYYY HH24:MI''',
'        ),',
'        USUARIO_SOLICITANTE,',
'        TIPO_OPERACION,',
'        PARAMETRO_1,',
'        PARAMETRO_2,',
'        PARAMETRO_3,',
'        PARAMETRO_4,',
'        OBSERVACIONES,',
'        ESTADO',
'    INTO',
'        L_FECHA,',
'        L_SOLICITANTE,',
'        L_OPERACION,',
'        L_PARAMETRO_1,',
'        L_PARAMETRO_2,',
'        L_PARAMETRO_3,',
'        L_PARAMETRO_4,',
'        L_OBSERVACIONES,',
'        L_ESTADO',
'    FROM SOLICITUD',
'    WHERE SOLICITUD_ID = L_SOLICITUD_ID;',
'',
'    ------------------------------------------------------------',
'    -- ASIGNAR A ITEMS APEX',
'    ------------------------------------------------------------',
'    :P61_FECHA        := L_FECHA;',
'    :P61_SOLICITANTE  := L_SOLICITANTE;',
'    :P61_OPERACION    := L_OPERACION;',
'    :P61_PARAMETRO_1  := L_PARAMETRO_1;',
'    :P61_PARAMETRO_2  := L_PARAMETRO_2;',
'    :P61_PARAMETRO_3  := L_PARAMETRO_3;',
'    :P61_PARAMETRO_4  := L_PARAMETRO_4;',
'    :P61_OBSERVACIONES := L_OBSERVACIONES;',
'    :P61_ESTADO       := L_ESTADO;',
'',
'EXCEPTION',
'    WHEN NO_DATA_FOUND THEN',
'        RAISE_APPLICATION_ERROR(',
'            -20002,',
'            ''No existe la solicitud ''',
'            || :P61_SOLICITUD_ID',
'        );',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>10000736751376911
,p_created_on=>wwv_flow_imp.dz('20260826210758Z')
,p_updated_on=>wwv_flow_imp.dz('20260826214339Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10000980842376913)
,p_process_sequence=>20
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Rechazar solicitud'
,p_static_id=>'rechazar-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_RESULTADO VARCHAR2(30);',
'    L_MENSAJE   VARCHAR2(4000);',
'BEGIN',
'',
'    FLUJO_APROBACION_PKG.RECHAZAR_SOLICITUD(',
'        P_SOLICITUD_ID      => :P61_SOLICITUD_ID,',
'        P_USUARIO_APROBADOR => :APP_USER,',
'        P_OBSERVACIONES     => :P61_OBSERVACIONES_APROBACION,',
'        P_RESULTADO         => L_RESULTADO,',
'        P_MENSAJE           => L_MENSAJE',
'    );',
'',
'    IF L_RESULTADO = ''OK'' THEN',
'        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE := L_MENSAJE;',
'    ELSE',
'        APEX_ERROR.ADD_ERROR(',
'            P_MESSAGE          => L_MENSAJE,',
'            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(10000529251376909)
,p_internal_uid=>10000980842376913
,p_created_on=>wwv_flow_imp.dz('20260826221208Z')
,p_updated_on=>wwv_flow_imp.dz('20260826221208Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00070
begin
wwv_flow_imp_page.create_page(
 p_id=>70
,p_name=>'Solicitudes para ejecutar'
,p_alias=>'SOLICITUDES-PARA-EJECUTAR'
,p_step_title=>'Solicitudes para ejecutar'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305075961854769)
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20260826222811Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260826223111Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(20004307706265565)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9289138556767609)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20260826222811Z')
,p_updated_on=>wwv_flow_imp.dz('20260826222811Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(20005106656265684)
,p_plug_name=>'Solicitudes Pendientes'
,p_static_id=>'solicitudes-pendientes'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    SOLICITUD_ID,',
'    FECHA_SOLICITUD,',
'    USUARIO_SOLICITANTE,',
'    TIPO_OPERACION,',
'    PARAMETRO_1,',
'    PARAMETRO_2,',
'    PARAMETRO_3,',
'    PARAMETRO_4,',
'    OBSERVACIONES,',
'    ESTADO',
'FROM SOLICITUD',
'WHERE ESTADO = ''APROBADA''',
'ORDER BY SOLICITUD_ID DESC'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20260826222811Z')
,p_updated_on=>wwv_flow_imp.dz('20260826223111Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(20005183814265684)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>20005183814265684
,p_created_on=>wwv_flow_imp.dz('20260826222811Z')
,p_updated_on=>wwv_flow_imp.dz('20260826223111Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(20010357323265792)
,p_db_column_name=>'ESTADO'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Estado'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826222811Z')
,p_updated_on=>wwv_flow_imp.dz('20260826222811Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(20006739515265785)
,p_db_column_name=>'FECHA_SOLICITUD'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Fecha'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826222811Z')
,p_updated_on=>wwv_flow_imp.dz('20260826222811Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(20010020632265791)
,p_db_column_name=>'OBSERVACIONES'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Observaciones'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826222811Z')
,p_updated_on=>wwv_flow_imp.dz('20260826222811Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(20008383399265788)
,p_db_column_name=>'PARAMETRO_1'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Parametro 1'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826222811Z')
,p_updated_on=>wwv_flow_imp.dz('20260826222811Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(20008752948265789)
,p_db_column_name=>'PARAMETRO_2'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Parametro 2'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826222811Z')
,p_updated_on=>wwv_flow_imp.dz('20260826222811Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(20009152063265790)
,p_db_column_name=>'PARAMETRO_3'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Parametro 3'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826222811Z')
,p_updated_on=>wwv_flow_imp.dz('20260826222811Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(20009546973265790)
,p_db_column_name=>'PARAMETRO_4'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Parametro 4'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826222811Z')
,p_updated_on=>wwv_flow_imp.dz('20260826222811Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(20006364863265783)
,p_db_column_name=>'SOLICITUD_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Solicitud'
,p_column_link=>'f?p=&APP_ID.:71:&SESSION.::&DEBUG.:61:P71_SOLICITUD_ID:#SOLICITUD_ID#'
,p_column_linktext=>'#SOLICITUD_ID#'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826222811Z')
,p_updated_on=>wwv_flow_imp.dz('20260826223111Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(20008024067265787)
,p_db_column_name=>'TIPO_OPERACION'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Operacion'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826222811Z')
,p_updated_on=>wwv_flow_imp.dz('20260826222811Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(20007158446265785)
,p_db_column_name=>'USUARIO_SOLICITANTE'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Solicitante'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260826222811Z')
,p_updated_on=>wwv_flow_imp.dz('20260826222811Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(20037048924726252)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'SOLICITUD_ID:FECHA_SOLICITUD:USUARIO_SOLICITANTE:TIPO_OPERACION:PARAMETRO_1:PARAMETRO_2:PARAMETRO_3:PARAMETRO_4:OBSERVACIONES:ESTADO'
,p_created_on=>wwv_flow_imp.dz('20260826222811Z')
,p_updated_on=>wwv_flow_imp.dz('20260826222811Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00071
begin
wwv_flow_imp_page.create_page(
 p_id=>71
,p_name=>'Ejecutar solicitud'
,p_alias=>'EJECUTAR-SOLICITUD'
,p_step_title=>'Ejecutar solicitud'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305075961854769)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260827074842Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260827081633Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19343182538434694)
,p_plug_name=>'Detalle de la solicitud'
,p_static_id=>'detalle-de-la-solicitud'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827074842Z')
,p_updated_on=>wwv_flow_imp.dz('20260827074842Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10030083056440955)
,p_button_sequence=>130
,p_button_plug_id=>wwv_flow_imp.id(19343182538434694)
,p_button_name=>'P71_BT_EJECUTAR'
,p_static_id=>'p61-bt-aceptar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'EJECUTAR'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260827074842Z')
,p_updated_on=>wwv_flow_imp.dz('20260827075943Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10030814692440957)
,p_button_sequence=>120
,p_button_plug_id=>wwv_flow_imp.id(19343182538434694)
,p_button_name=>'P71_BT_VOLVER'
,p_static_id=>'p61-bt-volver'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'VOLVER'
,p_button_redirect_url=>'f?p=&APP_ID.:70:&SESSION.::&DEBUG.:71::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260827074842Z')
,p_updated_on=>wwv_flow_imp.dz('20260827075943Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(10036478303440978)
,p_branch_name=>'er a solicitudes para ejecutar'
,p_branch_action=>'f?p=&APP_ID.:70:&SESSION.::&DEBUG.:70,71::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20260827074842Z')
,p_updated_on=>wwv_flow_imp.dz('20260827080835Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(20031533682817863)
,p_name=>'P71_ESTADO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(19343182538434694)
,p_prompt=>'Estado'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827074842Z')
,p_updated_on=>wwv_flow_imp.dz('20260827074842Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19345296129434705)
,p_name=>'P71_FECHA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19343182538434694)
,p_prompt=>'Fecha solicitud'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_grid_column=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827074842Z')
,p_updated_on=>wwv_flow_imp.dz('20260827074842Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(20031349157817862)
,p_name=>'P71_OBSERVACIONES'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(19343182538434694)
,p_prompt=>'Observaciones'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>12
,p_grid_column=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827074842Z')
,p_updated_on=>wwv_flow_imp.dz('20260827074842Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19345526482434707)
,p_name=>'P71_OPERACION'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(19343182538434694)
,p_prompt=>'Operacion'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>6
,p_grid_column=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827074842Z')
,p_updated_on=>wwv_flow_imp.dz('20260827080341Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(20031018926817858)
,p_name=>'P71_PARAMETRO_1'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(19343182538434694)
,p_prompt=>'Parametro 1'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>6
,p_grid_column=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827074842Z')
,p_updated_on=>wwv_flow_imp.dz('20260827074842Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(20031091227817859)
,p_name=>'P71_PARAMETRO_2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(19343182538434694)
,p_prompt=>'Parametro 2'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827074842Z')
,p_updated_on=>wwv_flow_imp.dz('20260827074842Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(20031220618817860)
,p_name=>'P71_PARAMETRO_3'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(19343182538434694)
,p_prompt=>'Parametro 3'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827074842Z')
,p_updated_on=>wwv_flow_imp.dz('20260827074842Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(20031316474817861)
,p_name=>'P71_PARAMETRO_4'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(19343182538434694)
,p_prompt=>'Parametro 4'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827074842Z')
,p_updated_on=>wwv_flow_imp.dz('20260827074842Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10001293847376916)
,p_name=>'P71_PASSWORD'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(19343182538434694)
,p_prompt=>unistr('Contrase\00F1a del nuevo usuario')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>64
,p_colspan=>5
,p_display_when=>'P71_OPERACION'
,p_display_when2=>'CREAR_USUARIO'
,p_display_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827075943Z')
,p_updated_on=>wwv_flow_imp.dz('20260827080341Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19345417319434706)
,p_name=>'P71_SOLICITANTE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(19343182538434694)
,p_prompt=>'Solicitante'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827074842Z')
,p_updated_on=>wwv_flow_imp.dz('20260827074842Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19345220181434704)
,p_name=>'P71_SOLICITUD_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19343182538434694)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827074842Z')
,p_updated_on=>wwv_flow_imp.dz('20260827074842Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(10001427498376918)
,p_validation_name=>unistr('Contrase\00F1a obligatoria para crear usuario')
,p_static_id=>unistr('contrase\00F1a-obligatoria-para-crear-usuario')
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P71_OPERACION <> ''CREAR_USUARIO''',
'OR :P71_PASSWORD IS NOT NULL'))
,p_validation2=>'PLSQL'
,p_validation_type=>'EXPRESSION'
,p_error_message=>unistr('Debe indicar la contrase\00F1a para crear el usuario')
,p_when_button_pressed=>wwv_flow_imp.id(10030083056440955)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20260827080715Z')
,p_updated_on=>wwv_flow_imp.dz('20260827080715Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10035150678440976)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cargar solicitud'
,p_static_id=>'cargar-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_SOLICITUD_ID  NUMBER;',
'BEGIN',
'    L_SOLICITUD_ID := TO_NUMBER(TRIM(:P71_SOLICITUD_ID));',
'',
'    SELECT',
'        TO_CHAR(FECHA_SOLICITUD, ''DD/MM/YYYY HH24:MI''),',
'        USUARIO_SOLICITANTE,',
'        TIPO_OPERACION,',
'        PARAMETRO_1,',
'        PARAMETRO_2,',
'        PARAMETRO_3,',
'        PARAMETRO_4,',
'        OBSERVACIONES,',
'        ESTADO',
'    INTO',
'        :P71_FECHA,',
'        :P71_SOLICITANTE,',
'        :P71_OPERACION,',
'        :P71_PARAMETRO_1,',
'        :P71_PARAMETRO_2,',
'        :P71_PARAMETRO_3,',
'        :P71_PARAMETRO_4,',
'        :P71_OBSERVACIONES,',
'        :P71_ESTADO',
'    FROM SOLICITUD',
'    WHERE SOLICITUD_ID = L_SOLICITUD_ID',
'      AND ESTADO = ''APROBADA'';',
'',
'EXCEPTION',
'    WHEN NO_DATA_FOUND THEN',
'        RAISE_APPLICATION_ERROR(',
'            -20001,',
unistr('            ''La solicitud no existe o no est\00E1 aprobada.'''),
'        );',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>10035150678440976
,p_created_on=>wwv_flow_imp.dz('20260827074842Z')
,p_updated_on=>wwv_flow_imp.dz('20260827075943Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10001397353376917)
,p_process_sequence=>10
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Ejecutar solicitud'
,p_static_id=>'ejecutar-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_RESULTADO VARCHAR2(30);',
'    L_MENSAJE   VARCHAR2(4000);',
'BEGIN',
'',
'    FLUJO_APROBACION_PKG.EJECUTAR_SOLICITUD(',
'        P_SOLICITUD_ID     => TO_NUMBER(:P71_SOLICITUD_ID),',
'        P_USUARIO_EJECUTOR => :APP_USER,',
'        P_DBLINK           => ''ATP2REMOTE_DBLINK'',',
'        P_PASSWORD_USUARIO => :P71_PASSWORD,',
'        P_RESULTADO        => L_RESULTADO,',
'        P_MENSAJE          => L_MENSAJE',
'    );',
'',
'    IF L_RESULTADO = ''OK'' THEN',
'',
'        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE :=',
'            NVL(L_MENSAJE, ''Solicitud ejecutada correctamente.'');',
'',
'    ELSE',
'',
'        RAISE_APPLICATION_ERROR(',
'            -20001,',
'            ''RESULTADO=['' || NVL(L_RESULTADO,''NULL'') ||',
'            ''] MENSAJE=['' || NVL(L_MENSAJE,''NULL'') || '']''',
'        );',
'',
'    END IF;',
'',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        RAISE_APPLICATION_ERROR(',
'            -20002,',
'            ''Error ejecutar solicitud '' ||',
'            :P71_SOLICITUD_ID ||',
'            '': '' || SQLERRM',
'        );',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(10030083056440955)
,p_internal_uid=>10001397353376917
,p_created_on=>wwv_flow_imp.dz('20260827075943Z')
,p_updated_on=>wwv_flow_imp.dz('20260827081633Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00080
begin
wwv_flow_imp_page.create_page(
 p_id=>80
,p_name=>unistr('Auditor\00EDa de ejecuciones')
,p_alias=>unistr('AUDITOR\00CDA-DE-EJECUCIONES')
,p_step_title=>unistr('Auditor\00EDa de ejecuciones')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305859246861106)
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20260827083231Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260827084312Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(30047043341969397)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9289138556767609)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20260827083231Z')
,p_updated_on=>wwv_flow_imp.dz('20260827083231Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(30047842291969516)
,p_plug_name=>'Solicitudes Ejecutadas'
,p_static_id=>'solicitudes-pendientes'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    AUDITORIA_ID,',
'    SOLICITUD_ID,',
'    FECHA_EJECUCION,',
'    USUARIO_APEX,',
'    ROL_APLICACION,',
'    TIPO_OPERACION,',
'    OBJETO_AFECTADO,',
'    DESTINATARIO,',
'    PRIVILEGIO,',
'    ESTADO,',
'    TIEMPO_MS,',
'    MENSAJE_ERROR,',
'    SQL_EJECUTADO',
'FROM AUDITORIA_EJECUCION',
'ORDER BY AUDITORIA_ID DESC;'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20260827083231Z')
,p_updated_on=>wwv_flow_imp.dz('20260827084312Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(30047919449969516)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>30047919449969516
,p_created_on=>wwv_flow_imp.dz('20260827083231Z')
,p_updated_on=>wwv_flow_imp.dz('20260827084312Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10001523404376919)
,p_db_column_name=>'AUDITORIA_ID'
,p_display_order=>10
,p_column_identifier=>'L'
,p_column_label=>'Auditoria'
,p_column_link=>'f?p=&APP_ID.:81:&SESSION.::&DEBUG.:81:P81_AUDITORIA_ID:#AUDITORIA_ID#'
,p_column_linktext=>'#AUDITORIA_ID#'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260827083904Z')
,p_updated_on=>wwv_flow_imp.dz('20260827084312Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10002022153376924)
,p_db_column_name=>'DESTINATARIO'
,p_display_order=>70
,p_column_identifier=>'Q'
,p_column_label=>'Destinatario'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260827083904Z')
,p_updated_on=>wwv_flow_imp.dz('20260827084111Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(30053092958969624)
,p_db_column_name=>'ESTADO'
,p_display_order=>90
,p_column_identifier=>'K'
,p_column_label=>'Estado'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260827083231Z')
,p_updated_on=>wwv_flow_imp.dz('20260827084111Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10001610533376920)
,p_db_column_name=>'FECHA_EJECUCION'
,p_display_order=>30
,p_column_identifier=>'M'
,p_column_label=>'Fecha'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'DD/MM/YYYY HH24:MI'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260827083904Z')
,p_updated_on=>wwv_flow_imp.dz('20260827084111Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10002317803376927)
,p_db_column_name=>'MENSAJE_ERROR'
,p_display_order=>130
,p_column_identifier=>'T'
,p_column_label=>'Mensaje Error'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260827083904Z')
,p_updated_on=>wwv_flow_imp.dz('20260827084111Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10001988786376923)
,p_db_column_name=>'OBJETO_AFECTADO'
,p_display_order=>60
,p_column_identifier=>'P'
,p_column_label=>'Objeto'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260827083904Z')
,p_updated_on=>wwv_flow_imp.dz('20260827084111Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10002105430376925)
,p_db_column_name=>'PRIVILEGIO'
,p_display_order=>80
,p_column_identifier=>'R'
,p_column_label=>'Privilegio'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260827083904Z')
,p_updated_on=>wwv_flow_imp.dz('20260827084111Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10001867599376922)
,p_db_column_name=>'ROL_APLICACION'
,p_display_order=>110
,p_column_identifier=>'O'
,p_column_label=>'Rol Aplicacion'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260827083904Z')
,p_updated_on=>wwv_flow_imp.dz('20260827084111Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(30049100498969615)
,p_db_column_name=>'SOLICITUD_ID'
,p_display_order=>20
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Solicitud'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20260827083231Z')
,p_updated_on=>wwv_flow_imp.dz('20260827084312Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10002472630376928)
,p_db_column_name=>'SQL_EJECUTADO'
,p_display_order=>140
,p_column_identifier=>'U'
,p_column_label=>'Sql Ejecutado'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260827083904Z')
,p_updated_on=>wwv_flow_imp.dz('20260827084111Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10002248428376926)
,p_db_column_name=>'TIEMPO_MS'
,p_display_order=>100
,p_column_identifier=>'S'
,p_column_label=>'Tiempo (Ms)'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260827083904Z')
,p_updated_on=>wwv_flow_imp.dz('20260827084111Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(30050759702969619)
,p_db_column_name=>'TIPO_OPERACION'
,p_display_order=>50
,p_column_identifier=>'E'
,p_column_label=>'Operacion'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260827083231Z')
,p_updated_on=>wwv_flow_imp.dz('20260827084111Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10001776386376921)
,p_db_column_name=>'USUARIO_APEX'
,p_display_order=>40
,p_column_identifier=>'N'
,p_column_label=>'Usuario'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260827083904Z')
,p_updated_on=>wwv_flow_imp.dz('20260827084111Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(30079784560430084)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'SOLICITUD_ID:TIPO_OPERACION:ESTADO'
,p_created_on=>wwv_flow_imp.dz('20260827083231Z')
,p_updated_on=>wwv_flow_imp.dz('20260827083904Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_00081
begin
wwv_flow_imp_page.create_page(
 p_id=>81
,p_name=>unistr('Detalle de auditor\00EDa')
,p_alias=>unistr('DETALLE-DE-AUDITOR\00CDA')
,p_step_title=>unistr('Detalle de auditor\00EDa')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(9305859246861106)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260827085201Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260827090351Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(29405289956255564)
,p_plug_name=>'Detalle de la solicitud'
,p_static_id=>'detalle-de-la-solicitud'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827085201Z')
,p_updated_on=>wwv_flow_imp.dz('20260827085201Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10063340363820872)
,p_button_sequence=>150
,p_button_plug_id=>wwv_flow_imp.id(29405289956255564)
,p_button_name=>'P81_BT_VOLVER'
,p_static_id=>'p61-bt-volver'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'VOLVER'
,p_button_redirect_url=>'f?p=&APP_ID.:80:&SESSION.::&DEBUG.:81::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_security_scheme=>wwv_flow_imp.id(9305859246861106)
,p_created_on=>wwv_flow_imp.dz('20260827085201Z')
,p_updated_on=>wwv_flow_imp.dz('20260827090102Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(29408944732255577)
,p_name=>'P81_AUDITORIA_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(29405289956255564)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827085201Z')
,p_updated_on=>wwv_flow_imp.dz('20260827085853Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(30094945169638733)
,p_name=>'P81_DESTINATARIO'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(29405289956255564)
,p_prompt=>'Destinatario'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827085201Z')
,p_updated_on=>wwv_flow_imp.dz('20260827085853Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(30095258233638736)
,p_name=>'P81_ESTADO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(29405289956255564)
,p_prompt=>'Estado'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827085201Z')
,p_updated_on=>wwv_flow_imp.dz('20260827085853Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(29409020680255578)
,p_name=>'P81_FECHA'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(29405289956255564)
,p_prompt=>'Fecha solicitud'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827085201Z')
,p_updated_on=>wwv_flow_imp.dz('20260827090310Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10002669270376930)
,p_name=>'P81_MENSAJE_ERROR'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(29405289956255564)
,p_prompt=>'Mensaje Error'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>12
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827085853Z')
,p_updated_on=>wwv_flow_imp.dz('20260827085937Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(30094815778638732)
,p_name=>'P81_OBJETO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(29405289956255564)
,p_prompt=>'Objeto'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827085201Z')
,p_updated_on=>wwv_flow_imp.dz('20260827085853Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(29409251033255580)
,p_name=>'P81_OPERACION'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(29405289956255564)
,p_prompt=>'Operacion'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>6
,p_grid_column=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827085201Z')
,p_updated_on=>wwv_flow_imp.dz('20260827085853Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(30095041025638734)
,p_name=>'P81_PRIVILEGIO'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(29405289956255564)
,p_prompt=>'Privilegio'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827085201Z')
,p_updated_on=>wwv_flow_imp.dz('20260827085853Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(30094743477638731)
,p_name=>'P81_ROL'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(29405289956255564)
,p_prompt=>'Rol'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827085201Z')
,p_updated_on=>wwv_flow_imp.dz('20260827090331Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10002576386376929)
,p_name=>'P81_SOLICITUD_ID'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(29405289956255564)
,p_prompt=>'Solicitud Id'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827085853Z')
,p_updated_on=>wwv_flow_imp.dz('20260827085853Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10002783732376931)
,p_name=>'P81_SQL_EJECUTADO'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(29405289956255564)
,p_prompt=>'Sql Ejecutado'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_colspan=>12
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827085853Z')
,p_updated_on=>wwv_flow_imp.dz('20260827085937Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(30095073708638735)
,p_name=>'P81_TIEMPO_MS'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(29405289956255564)
,p_prompt=>'Tiempo Ms'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827085201Z')
,p_updated_on=>wwv_flow_imp.dz('20260827090351Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(29409141870255579)
,p_name=>'P81_USUARIO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(29405289956255564)
,p_prompt=>'Usuario'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>6
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260827085201Z')
,p_updated_on=>wwv_flow_imp.dz('20260827085853Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10068041423820877)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cargar auditoria'
,p_static_id=>'cargar-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_AUDITORIA_ID NUMBER;',
'BEGIN',
'',
'    IF :P81_AUDITORIA_ID IS NULL',
'       OR NOT REGEXP_LIKE(TRIM(:P81_AUDITORIA_ID), ''^[0-9]+$'')',
'    THEN',
'        RAISE_APPLICATION_ERROR(',
'            -20001,',
unistr('            ''ID de auditor\00EDa no v\00E1lido.'''),
'        );',
'    END IF;',
'',
'    L_AUDITORIA_ID := TO_NUMBER(TRIM(:P81_AUDITORIA_ID));',
'',
'    SELECT',
'        SOLICITUD_ID,',
'        TO_CHAR(FECHA_EJECUCION, ''DD/MM/YYYY HH24:MI:SS''),',
'        USUARIO_APEX,',
'        ROL_APLICACION,',
'        TIPO_OPERACION,',
'        OBJETO_AFECTADO,',
'        DESTINATARIO,',
'        PRIVILEGIO,',
'        ESTADO,',
'        TIEMPO_MS,',
'        MENSAJE_ERROR,',
'        SQL_EJECUTADO',
'    INTO',
'        :P81_SOLICITUD_ID,',
'        :P81_FECHA,',
'        :P81_USUARIO,',
'        :P81_ROL,',
'        :P81_OPERACION,',
'        :P81_OBJETO,',
'        :P81_DESTINATARIO,',
'        :P81_PRIVILEGIO,',
'        :P81_ESTADO,',
'        :P81_TIEMPO_MS,',
'        :P81_MENSAJE_ERROR,',
'        :P81_SQL_EJECUTADO',
'    FROM AUDITORIA_EJECUCION',
'    WHERE AUDITORIA_ID = L_AUDITORIA_ID;',
'',
'EXCEPTION',
'    WHEN NO_DATA_FOUND THEN',
'        RAISE_APPLICATION_ERROR(',
'            -20002,',
unistr('            ''No existe el registro de auditor\00EDa solicitado.'''),
'        );',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>10068041423820877
,p_created_on=>wwv_flow_imp.dz('20260827085201Z')
,p_updated_on=>wwv_flow_imp.dz('20260827090102Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10067687604820877)
,p_process_sequence=>10
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Ejecutar solicitud'
,p_static_id=>'ejecutar-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    L_RESULTADO VARCHAR2(30);',
'    L_MENSAJE   VARCHAR2(4000);',
'BEGIN',
'',
'    FLUJO_APROBACION_PKG.EJECUTAR_SOLICITUD(',
'        P_SOLICITUD_ID     => TO_NUMBER(:P81_SOLICITUD_ID),',
'        P_USUARIO_EJECUTOR => :APP_USER,',
'        P_DBLINK           => ''ATP2REMOTE_DBLINK'',',
'        P_PASSWORD_USUARIO => :P81_PASSWORD,',
'        P_RESULTADO        => L_RESULTADO,',
'        P_MENSAJE          => L_MENSAJE',
'    );',
'',
'    IF L_RESULTADO = ''OK'' THEN',
'',
'        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE :=',
'            NVL(L_MENSAJE, ''Solicitud ejecutada correctamente.'');',
'',
'    ELSE',
'',
'        RAISE_APPLICATION_ERROR(',
'            -20001,',
'            ''RESULTADO=['' || NVL(L_RESULTADO,''NULL'') ||',
'            ''] MENSAJE=['' || NVL(L_MENSAJE,''NULL'') || '']''',
'        );',
'',
'    END IF;',
'',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        RAISE_APPLICATION_ERROR(',
'            -20002,',
'            ''Error ejecutar solicitud '' ||',
'            :P81_SOLICITUD_ID ||',
'            '': '' || SQLERRM',
'        );',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>10067687604820877
,p_created_on=>wwv_flow_imp.dz('20260827085201Z')
,p_updated_on=>wwv_flow_imp.dz('20260827085854Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>unistr('Administraci\00F3n Segura Oracle - Log In')
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2102634289808461002
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_last_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9294885744767723)
,p_plug_name=>unistr('Administraci\00F3n Segura Oracle')
,p_static_id=>unistr('administraci\00F3n-segura-oracle')
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2675634334296186762
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9296410516767738)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(9294885744767723)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9295726489767734)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(9294885744767723)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2042262243893469891
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9296112948767737)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(9294885744767723)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2042262243893469891
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9295369384767732)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(9294885744767723)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2042262243893469891
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9300561823767745)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9300561823767745
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9300121788767744)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>9300121788767744
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9296895507767740)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9296895507767740
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(9297898541767743)
,p_page_process_id=>wwv_flow_imp.id(9296895507767740)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(9298357159767743)
,p_page_process_id=>wwv_flow_imp.id(9296895507767740)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'API_DEFAULT'
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(9297330773767742)
,p_page_process_id=>wwv_flow_imp.id(9296895507767740)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9298774325767743)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9298774325767743
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(9299760631767744)
,p_page_process_id=>wwv_flow_imp.id(9298774325767743)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(9299299514767744)
,p_page_process_id=>wwv_flow_imp.id(9298774325767743)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
,p_created_on=>wwv_flow_imp.dz('20260820174223Z')
,p_updated_on=>wwv_flow_imp.dz('20260820174223Z')
,p_created_by=>'TFG_ADMIN'
,p_updated_by=>'TFG_ADMIN'
);
end;
/
prompt --application/deployment/definition
begin
null;
end;
/
prompt --application/deployment/checks
begin
null;
end;
/
prompt --application/deployment/buildoptions
begin
null;
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
