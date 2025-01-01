*"* use this source file for your ABAP unit test classes
class _ definition deferred.

class zcl_l4a_db_config_fty definition local friends _.

class _ definition
        final
        for testing
        risk level harmless
        duration short.

  private section.

    constants _bal_logger_config type abp_entity_name value `ZU_L4A_LoggerConfig`.

    class-methods class_setup.

    methods setup.

    class-methods class_teardown.

    methods constructor_sets_attr for testing.

    methods config_rets_ent_function_val for testing.

    methods config_throws_when_no_f_val for testing.

    class-data _env type ref to if_botd_mockemlapi_bo_test_env.

endclass.
class _ implementation.

  method class_setup.

    final(root_entity) = value if_botd_types_def=>tt_bdef_root_entities( ( _bal_logger_config ) ).

    final(cfg) = cl_botd_mockemlapi_bo_test_env=>prepare_environment_config( )->set_bdef_dependencies( root_entity )->handle_draft( root_entity ).

    _env = cl_botd_mockemlapi_bo_test_env=>create( cfg ).

  endmethod.
  method setup.

    _env->clear_doubles( ).

  endmethod.
  method class_teardown.

    _env->destroy( ).

  endmethod.
  method constructor_sets_attr.

    "act
    final(o) = new zcl_l4a_db_config_fty( ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = sy-uname
                                        act = o->_user ).

  endmethod.
  method config_rets_ent_function_val.

    "data has to be declared (not types) or the framework explodes
    data f_input type table for function import ZU_L4A_LoggerConfig\\LoggerConfiguration~GetActiveLogLevel.

    data f_result type table for function result ZU_L4A_LoggerConfig\\LoggerConfiguration~GetActiveLogLevel.

    "arrange
    final(reader_input_builder) = cl_botd_mockemlapi_bldrfactory=>get_input_config_builder( )->for_read( ).

    final(key) = value zif_l4a_logger=>t_key( object = cl_abap_context_info=>get_user_technical_name( ) ).

    f_input = value #( ( %param = value #( Object = key-object
                                           SubObject = key-sub_obj
                                           ExternalId = key-ext_id
                                           UserName = sy-uname ) ) ).

    final(key_input_cfg_part) = reader_input_builder->build_entity_part( 'LoggerConfiguration' )->set_instances_for_function( f_input ).

    final(key_input_cfg) = reader_input_builder->build_input_for_eml( )->add_entity_part( key_input_cfg_part ).

    final(l) = zif_l4a_config=>level-debug.

    f_result = value #( ( %param-Val = conv #( l ) ) ).

    final(level_output_cfg) = cl_botd_mockemlapi_bldrfactory=>get_output_config_builder( )->for_read( )->build_output_for_eml( )->set_result_for_function( f_result ).

    _env->get_test_double( _bal_logger_config )->configure_call( )->for_read( )->when_input( key_input_cfg )->then_set_output( level_output_cfg ).

    final(o) = cast zif_l4a_config_fty( new zcl_l4a_db_config_fty( ) ).

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = l
                                        act = o->config( key )->current_level( ) ).

  endmethod.
  method config_throws_when_no_f_val.

    "data has to be declared (not types) or the framework explodes
    data f_input type table for function import ZU_L4A_LoggerConfig\\LoggerConfiguration~GetActiveLogLevel.

    data f_result type table for function result ZU_L4A_LoggerConfig\\LoggerConfiguration~GetActiveLogLevel.

    "arrange
    final(reader_input_builder) = cl_botd_mockemlapi_bldrfactory=>get_input_config_builder( )->for_read( ).

    final(key) = value zif_l4a_logger=>t_key( object = cl_abap_context_info=>get_user_technical_name( ) ).

    f_input = value #( ( %param = value #( Object = key-object
                                           SubObject = key-sub_obj
                                           ExternalId = key-ext_id
                                           UserName = sy-uname ) ) ).

    final(key_input_cfg_part) = reader_input_builder->build_entity_part( 'LoggerConfiguration' )->set_instances_for_function( f_input ).

    final(key_input_cfg) = reader_input_builder->build_input_for_eml( )->add_entity_part( key_input_cfg_part ).

    final(level_output_cfg) = cl_botd_mockemlapi_bldrfactory=>get_output_config_builder( )->for_read( )->build_output_for_eml( )->set_result_for_function( f_result ).

    _env->get_test_double( _bal_logger_config )->configure_call( )->for_read( )->when_input( key_input_cfg )->then_set_output( level_output_cfg ).

    final(o) = cast zif_l4a_config_fty( new zcl_l4a_db_config_fty( ) ).

    "act
    try.

      o->config( key )->current_level( ).

    catch cx_sy_no_handler into final(e) ##NO_HANDLER.

    endtry.

    "assert
    cl_abap_unit_assert=>assert_bound( act = e->previous
                                       msg = 'Missing return is ignored because it should always return something' ).

  endmethod.

endclass.
