*"* use this source file for your ABAP unit test classes

"! <p class="shorttext synchronized" lang="EN">Tests with transactional buffer doubles</p>
class _txbufdb definition
               final
               for testing
               risk level harmless
               duration short.

  private section.

    types t_data type standard table of zl4a_logger_cfg with empty key.

    class-methods class_setup.

    methods setup.

    class-methods class_teardown.

    methods level_0_matches_wildcards_err for testing.

    methods level_1_matches_wildcards_err for testing.

    methods level_2_matches_wildcards_err for testing.

    methods level_3_matches_wildcards_err for testing.

    methods from_natural_id_finds for testing.

    methods from_natural_id_no_finds for testing.

    methods from_natural_id_two_misses for testing.

    methods from_natural_id_same_id_twice for testing.

    class-data _cds_env type ref to if_cds_test_environment.

    class-data _rap_env type ref to if_botd_txbufdbl_bo_test_env.

    class-data _o type ref to lhc_LoggerConfiguration.

endclass.

"! <p class="shorttext synchronized" lang="EN">Tests mocking EML APIs</p>
class _mockeml definition
               final
               for testing
               risk level harmless
               duration short.

  private section.

    constants _current_root type abp_entity_name value `ZR_L4A_LoggerConfig`.

    types t_data type standard table of zl4a_logger_cfg with empty key.

    class-methods class_setup.

    methods setup.

    class-methods class_teardown.

    methods duplicates_rets_error for testing.

    methods repeated_entry_rets_one_error for testing.

    class-data _cds_env type ref to if_cds_test_environment.

    class-data _rap_env type ref to if_botd_mockemlapi_bo_test_env.

    class-data _o type ref to lhc_loggerconfiguration.

endclass.
class _txbufdb implementation.

  method class_setup.

    _cds_env = cl_cds_test_environment=>create( 'ZR_L4A_LoggerConfig' ).

    final(root_entity) = value if_botd_types_def=>tt_bdef_root_entities( ( 'ZR_L4A_LoggerConfig' ) ).

    final(rap_cfg) = cl_botd_txbufdbl_bo_test_env=>prepare_environment_config( )->set_bdef_dependencies( root_entity )->handle_draft( root_entity ).

    _rap_env = cl_botd_txbufdbl_bo_test_env=>create( rap_cfg ).

  endmethod.
  method setup.

    _cds_env->clear_doubles( ).

    _rap_env->clear_doubles( ).

  endmethod.
  method class_teardown.

    _cds_env->destroy( ).

    _rap_env->destroy( ).

  endmethod.
  method level_0_matches_wildcards_err.

    data failed type response for failed late ZR_L4A_LoggerConfig.

    data reported type response for reported late ZR_L4A_LoggerConfig.

    "arrange
    final(i) = xco_cp=>uuid( )->value.

    modify entities of ZR_L4A_LoggerConfig
     entity LoggerConfiguration
       create fields ( Id Object SubObject ExternalId SpecificityLevel )
              auto fill cid
              with value #( ( %data = value #( %key = value #( Id = i )
                                               Object = ''
                                               SubObject = ''
                                               ExternalId = ''
                                               SpecificityLevel = 0 ) ) )
     mapped final(mapped).

    cl_abap_unit_assert=>assume_true( act = xsdbool( mapped is not initial )
                                      msg = 'The test double was not set up correctly' ).

    create object _o for testing.

    "act
    _o->LevelMatchesWildcards( exporting keys = corresponding #( mapped-LoggerConfiguration )
                               changing failed = failed
                                        reported = reported ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( lines( failed-LoggerConfiguration ) eq 1
                                               and failed-LoggerConfiguration[ 1 ]-%fail-cause eq if_abap_behv=>cause-unspecific
                                               and lines( reported-LoggerConfiguration ) eq 2
                                               and reported-LoggerConfiguration[ 1 ]-%msg is not bound
                                               and reported-LoggerConfiguration[ 2 ]-%msg is bound ) ).

  endmethod.
  method level_1_matches_wildcards_err.

    data failed type response for failed late ZR_L4A_LoggerConfig.

    data reported type response for reported late ZR_L4A_LoggerConfig.

    "arrange
    final(i) = xco_cp=>uuid( )->value.

    modify entities of ZR_L4A_LoggerConfig
     entity LoggerConfiguration
       create fields ( Id Object SubObject ExternalId SpecificityLevel )
              auto fill cid
              with value #( ( %data = value #( %key = value #( Id = i )
                                               Object = ''
                                               SubObject = 'N'
                                               ExternalId = 'N'
                                               SpecificityLevel = 1 ) ) )
     mapped final(mapped).

    cl_abap_unit_assert=>assume_true( act = xsdbool( mapped is not initial )
                                      msg = 'The test double was not set up correctly' ).

    create object _o for testing.

    "act
    _o->LevelMatchesWildcards( exporting keys = corresponding #( mapped-LoggerConfiguration )
                               changing failed = failed
                                        reported = reported ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( lines( failed-LoggerConfiguration ) eq 1
                                               and failed-LoggerConfiguration[ 1 ]-%fail-cause eq if_abap_behv=>cause-unspecific
                                               and lines( reported-LoggerConfiguration ) eq 2
                                               and reported-LoggerConfiguration[ 1 ]-%msg is not bound
                                               and reported-LoggerConfiguration[ 2 ]-%msg is bound ) ).

  endmethod.
  method level_2_matches_wildcards_err.

    data failed type response for failed late ZR_L4A_LoggerConfig.

    data reported type response for reported late ZR_L4A_LoggerConfig.

    "arrange
    final(i) = xco_cp=>uuid( )->value.

    modify entities of ZR_L4A_LoggerConfig
     entity LoggerConfiguration
       create fields ( Id Object SubObject ExternalId SpecificityLevel )
              auto fill cid
              with value #( ( %data = value #( %key = value #( Id = i )
                                               Object = ''
                                               SubObject = ''
                                               ExternalId = 'N'
                                               SpecificityLevel = 2 ) ) )
     mapped final(mapped).

    cl_abap_unit_assert=>assume_true( act = xsdbool( mapped is not initial )
                                      msg = 'The test double was not set up correctly' ).

    create object _o for testing.

    "act
    _o->LevelMatchesWildcards( exporting keys = corresponding #( mapped-LoggerConfiguration )
                               changing failed = failed
                                        reported = reported ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( lines( failed-LoggerConfiguration ) eq 1
                                               and failed-LoggerConfiguration[ 1 ]-%fail-cause eq if_abap_behv=>cause-unspecific
                                               and lines( reported-LoggerConfiguration ) eq 2
                                               and reported-LoggerConfiguration[ 1 ]-%msg is not bound
                                               and reported-LoggerConfiguration[ 2 ]-%msg is bound ) ).

  endmethod.
  method level_3_matches_wildcards_err.

    data failed type response for failed late ZR_L4A_LoggerConfig.

    data reported type response for reported late ZR_L4A_LoggerConfig.

    "arrange
    final(i) = xco_cp=>uuid( )->value.

    modify entities of ZR_L4A_LoggerConfig
     entity LoggerConfiguration
       create fields ( Id Object SubObject ExternalId SpecificityLevel )
              auto fill cid
              with value #( ( %data = value #( %key = value #( Id = i )
                                               Object = '*'
                                               SubObject = '*'
                                               ExternalId = '*'
                                               SpecificityLevel = 3 ) ) )
     mapped final(mapped).

    cl_abap_unit_assert=>assume_true( act = xsdbool( mapped is not initial )
                                      msg = 'The test double was not set up correctly' ).

    create object _o for testing.

    "act
    _o->levelMatchesWildcards( exporting keys = corresponding #( mapped-LoggerConfiguration )
                               changing failed = failed
                                        reported = reported ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( lines( failed-LoggerConfiguration ) eq 1
                                               and failed-LoggerConfiguration[ 1 ]-%fail-cause eq if_abap_behv=>cause-unspecific
                                               and lines( reported-LoggerConfiguration ) eq 2
                                               and reported-LoggerConfiguration[ 1 ]-%msg is not bound
                                               and reported-LoggerConfiguration[ 2 ]-%msg is bound ) ).

  endmethod.
  method from_natural_id_finds.

    data result type table for function result ZR_L4A_LoggerConfig\\LoggerConfiguration~GetFromNaturalId.

    data failed type response for failed early ZR_L4A_LoggerConfig.

    data reported type response for reported early ZR_L4A_LoggerConfig.

    "arrange
    final(i) = xco_cp=>uuid( )->value.

    modify entities of ZR_L4A_LoggerConfig
     entity LoggerConfiguration
       create fields ( Id Object SubObject ExternalId )
              auto fill cid
              with value #( ( %data = value #( %key = value #( Id = i )
                                               Object = 'O'
                                               SubObject = 'S'
                                               ExternalId = 'E' ) ) )
     mapped final(mapped).

    cl_abap_unit_assert=>assume_true( act = xsdbool( mapped is not initial )
                                      msg = 'The test double was not set up correctly' ).

    _cds_env->insert_test_data( value t_data( ( id = i
                                                object = 'O'
                                                sub_object = 'S'
                                                external_id = 'E' ) ) ).

    create object _o for testing.

    "act
    _o->GetFromNaturalId( exporting keys = value #( ( %cid = mapped-LoggerConfiguration[ 1 ]-%cid
                                                      %param = value #( Object = 'O'
                                                                        SubObject = 'S'
                                                                        ExternalId = 'E' ) ) )
                                    requested_fields = value #( Object = if_abap_behv=>mk-on
                                                                SubObject = if_abap_behv=>mk-on
                                                                ExternalId = if_abap_behv=>mk-on )
                          changing result = result
                                   failed = failed
                                   reported = reported ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( result[ 1 ]-%param-%tky-Id eq i
                                               and failed is initial
                                               and reported is initial ) ).

  endmethod.
  method from_natural_id_no_finds.

    data result type table for function result ZR_L4A_LoggerConfig\\LoggerConfiguration~GetFromNaturalId.

    data failed type response for failed early ZR_L4A_LoggerConfig.

    data reported type response for reported early ZR_L4A_LoggerConfig.

    "arrange
    create object _o for testing.

    "act
    _o->GetFromNaturalId( exporting keys = value #( ( %cid = `something`
                                                      %param = value #( Object = 'O'
                                                                        SubObject = 'S'
                                                                        ExternalId = 'E' ) ) )
                                    requested_fields = value #( Object = if_abap_behv=>mk-on
                                                                SubObject = if_abap_behv=>mk-on
                                                                ExternalId = if_abap_behv=>mk-on )
                          changing result = result
                                   failed = failed
                                   reported = reported ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( lines( failed-LoggerConfiguration ) eq 1
                                               and failed-LoggerConfiguration[ 1 ]-%fail-cause eq if_abap_behv=>cause-not_found
                                               and reported-LoggerConfiguration is initial ) ).

  endmethod.
  method from_natural_id_two_misses.

    data result type table for function result ZR_L4A_LoggerConfig\\LoggerConfiguration~GetFromNaturalId.

    data failed type response for failed early ZR_L4A_LoggerConfig.

    data reported type response for reported early ZR_L4A_LoggerConfig.

    "arrange
    create object _o for testing.

    "act
    _o->GetFromNaturalId( exporting keys = value #( ( %cid = `something`
                                                      %param = value #( Object = 'O1'
                                                                        SubObject = 'S'
                                                                        ExternalId = 'E' ) )
                                                    ( %cid = `something else`
                                                      %param = value #( Object = 'O2'
                                                                        SubObject = 'S'
                                                                        ExternalId = 'E' ) ) )
                                    requested_fields = value #( Object = if_abap_behv=>mk-on
                                                                SubObject = if_abap_behv=>mk-on
                                                                ExternalId = if_abap_behv=>mk-on )
                          changing result = result
                                   failed = failed
                                   reported = reported ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( lines( failed-LoggerConfiguration ) eq 2
                                               and result is initial
                                               and reported-LoggerConfiguration is initial ) ).

  endmethod.
  method from_natural_id_same_id_twice.

    data result type table for function result ZR_L4A_LoggerConfig\\LoggerConfiguration~GetFromNaturalId.

    data failed type response for failed early ZR_L4A_LoggerConfig.

    data reported type response for reported early ZR_L4A_LoggerConfig.

    "arrange
    final(i) = xco_cp=>uuid( )->value.

    modify entities of ZR_L4A_LoggerConfig
     entity LoggerConfiguration
       create fields ( Id Object SubObject ExternalId )
              auto fill cid
              with value #( ( %data = value #( %key = value #( Id = i )
                                               Object = 'O'
                                               SubObject = 'S'
                                               ExternalId = 'E' ) ) )
     mapped final(mapped).

    cl_abap_unit_assert=>assume_true( act = xsdbool( mapped is not initial )
                                      msg = 'The test double was not set up correctly' ).

    _cds_env->insert_test_data( value t_data( ( id = i
                                                object = 'O'
                                                sub_object = 'S'
                                                external_id = 'E' ) ) ).

    create object _o for testing.

    "act
    _o->GetFromNaturalId( exporting keys = value #( ( %cid = `some`
                                                      %param = value #( Object = 'O'
                                                                        SubObject = 'S'
                                                                        ExternalId = 'E' ) )
                                                    ( %cid = `other`
                                                      %param = value #( Object = 'O'
                                                                        SubObject = 'S'
                                                                        ExternalId = 'E' ) ) )
                                    requested_fields = value #( Object = if_abap_behv=>mk-on
                                                                SubObject = if_abap_behv=>mk-on
                                                                ExternalId = if_abap_behv=>mk-on )
                          changing result = result
                                   failed = failed
                                   reported = reported ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( lines( result ) eq 2
                                               and result[ key cid %cid = `some` ]-%param-%tky-Id eq i
                                               and result[ key cid %cid = `other` ]-%param-%tky-Id eq i
                                               and failed is initial
                                               and reported is initial ) ).

  endmethod.

endclass.
class _mockeml implementation.

  method class_setup.

    _cds_env = cl_cds_test_environment=>create( 'ZR_L4A_LoggerConfig' ).

    final(root_entity) = value if_botd_types_def=>tt_bdef_root_entities( ( _current_root ) ).

    final(rap_cfg) = cl_botd_mockemlapi_bo_test_env=>prepare_environment_config( )->set_bdef_dependencies( root_entity )->handle_draft( root_entity ).

    _rap_env = cl_botd_mockemlapi_bo_test_env=>create( rap_cfg ).

  endmethod.
  method setup.

    _cds_env->clear_doubles( ).

    _rap_env->clear_doubles( ).

  endmethod.
  method class_teardown.

    _cds_env->destroy( ).

    _rap_env->destroy( ).

  endmethod.
  method duplicates_rets_error.

    data failed type response for failed late ZR_L4A_LoggerConfig.

    data reported type response for reported late ZR_L4A_LoggerConfig.

    "data has to be declared (not types) or the framework explodes
    data input_read type table for read import ZR_L4A_LoggerConfig\\LoggerConfiguration.

    data result_read type table for read result ZR_L4A_LoggerConfig\\LoggerConfiguration.

    data input_GFNI_func type table for function import ZR_L4A_LoggerConfig\\LoggerConfiguration~GetFromNaturalId.

    data result_GFNI_func type table for function result ZR_L4A_LoggerConfig\\LoggerConfiguration~GetFromNaturalId.

    "arrange
    final(reader_input_builder) = cl_botd_mockemlapi_bldrfactory=>get_input_config_builder( )->for_read( ).

    final(key) = value ZM_L4A_LoggerNaturalId( Object = cl_abap_context_info=>get_user_technical_name( ) ).

    final(i) = xco_cp=>uuid( )->value.

    input_read = value #( ( %tky = value #( %key = value #( Id = i ) ) ) ).

    final(key_input_cfg_part_read) = reader_input_builder->build_entity_part( 'LoggerConfiguration' )->set_instances_for_read( input_read ).

    final(key_input_cfg_read) = reader_input_builder->build_input_for_eml( )->add_entity_part( key_input_cfg_part_read ).

    result_read = value #( ( %data = value #( base corresponding #( key )
                                              %key = value #( Id = i ) ) ) ).

    final(output_cfg_read) = cl_botd_mockemlapi_bldrfactory=>get_output_config_builder( )->for_read( )->build_output_for_eml( )->set_result_for_read( result_read ).

    _rap_env->get_test_double( _current_root )->configure_call( )->for_read( )->when_input( key_input_cfg_read )->then_set_output( output_cfg_read ).

    input_GFNI_func = value #( ( %param = key ) ).

    final(key_input_cfg_part_GFNI_func) = reader_input_builder->build_entity_part( 'LoggerConfiguration' )->set_instances_for_function( input_GFNI_func ).

    final(key_input_cfg_GFNI_func) = reader_input_builder->build_input_for_eml( )->add_entity_part( key_input_cfg_part_GFNI_func ).

    result_GFNI_func = value #( ( %param = corresponding #( key ) ) ).

    final(output_cfg_GFNI_func) = cl_botd_mockemlapi_bldrfactory=>get_output_config_builder( )->for_read( )->build_output_for_eml( )->set_result_for_function( result_GFNI_func ).

    _rap_env->get_test_double( _current_root )->configure_call( )->for_read( )->when_input( key_input_cfg_GFNI_func )->then_set_output( output_cfg_GFNI_func ).

    create object _o for testing.

    "act
    _o->noDuplicates( exporting keys = value #( ( %tky = value #( %key = value #( Id = i ) ) ) )
                      changing failed = failed
                               reported = reported ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( lines( failed-LoggerConfiguration ) eq 1
                                               and failed-LoggerConfiguration[ 1 ]-%fail-cause eq if_abap_behv=>cause-unspecific
                                               and lines( reported-LoggerConfiguration ) eq 2
                                               and reported-LoggerConfiguration[ 1 ]-%msg is not bound
                                               and reported-LoggerConfiguration[ 2 ]-%msg is bound ) ).

  endmethod.
  method repeated_entry_rets_one_error.

    data failed type response for failed late ZR_L4A_LoggerConfig.

    data reported type response for reported late ZR_L4A_LoggerConfig.

    "data has to be declared (not types) or the framework explodes
    data input_read type table for read import ZR_L4A_LoggerConfig\\LoggerConfiguration.

    data result_read type table for read result ZR_L4A_LoggerConfig\\LoggerConfiguration.

    data input_func type table for function import ZR_L4A_LoggerConfig\\LoggerConfiguration~GetFromNaturalId.

    data result_func type table for function result ZR_L4A_LoggerConfig\\LoggerConfiguration~GetFromNaturalId.

    "arrange
    final(some_id) = xco_cp=>uuid( )->value.

    final(other_id) = xco_cp=>uuid( )->value.

    final(existing_natural_id) = value ZM_L4A_LoggerNaturalId( Object = 'O1' ).

    final(new_natural_id) = value ZM_L4A_LoggerNaturalId( Object = 'O2' ).

    input_read = value #( ( %tky = value #( %key = value #( Id = some_id ) ) )
                          ( %tky = value #( %key = value #( Id = other_id ) ) ) ).

    result_read = value #( ( %data = value #( base corresponding #( existing_natural_id )
                                              %key = value #( Id = some_id ) ) )
                           ( %data = value #( base corresponding #( new_natural_id )
                                              %key = value #( Id = other_id ) ) ) ).

    input_func = value #( ( %param = existing_natural_id )
                          ( %param = new_natural_id ) ).

    result_func = value #( ( %param = corresponding #( existing_natural_id ) )
                           ( %param = corresponding #( existing_natural_id ) ) ).

    final(input_builder) = cl_botd_mockemlapi_bldrfactory=>get_input_config_builder( )->for_read( ).

    final(input_part_read) = input_builder->build_entity_part( 'LoggerConfiguration' )->set_instances_for_read( input_read ).

    final(input_cfg_read) = input_builder->build_input_for_eml( )->add_entity_part( input_part_read ).

    final(output_cfg_read) = cl_botd_mockemlapi_bldrfactory=>get_output_config_builder( )->for_read( )->build_output_for_eml( )->set_result_for_read( result_read ).

    _rap_env->get_test_double( _current_root )->configure_call( )->for_read( )->when_input( input_cfg_read )->then_set_output( output_cfg_read ).

    final(input_part_func) = input_builder->build_entity_part( 'LoggerConfiguration' )->set_instances_for_function( input_func ).

    final(input_cfg_func) = input_builder->build_input_for_eml( )->add_entity_part( input_part_func ).

    final(output_cfg_func) = cl_botd_mockemlapi_bldrfactory=>get_output_config_builder( )->for_read( )->build_output_for_eml( )->set_result_for_function( result_func ).

    _rap_env->get_test_double( _current_root )->configure_call( )->for_read( )->when_input( input_cfg_func )->then_set_output( output_cfg_func ).

    create object _o for testing.

    "act
    _o->noDuplicates( exporting keys = value #( ( %tky = value #( %key = value #( Id = some_id ) ) )
                                                ( %tky = value #( %key = value #( Id = other_id ) ) ) )
                      changing failed = failed
                               reported = reported ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( lines( failed-LoggerConfiguration ) eq 1
                                               and failed-LoggerConfiguration[ 1 ]-%key-Id eq some_id
                                               and lines( reported-LoggerConfiguration ) eq 3
                                               and reported-LoggerConfiguration[ 3 ]-%msg is bound ) ).

  endmethod.

endclass.

"! Testing {@link .LHC_LOGGERCONFIGURATION}
class _lhc_LoggerConfiguration definition
                               final
                               for testing
                               risk level harmless
                               duration short.

  private section.

    constants _root_entity type abp_entity_name value `ZR_L4A_LoggerConfig`.

    types _t_configs type standard table of ZR_L4A_LoggerConfig with empty key.

    class-methods class_setup.

    methods setup.

    methods active_log_level_finds for testing.

    methods active_log_level_no_finds for testing.

    methods active_log_level_of_user for testing.

    methods active_log_level_two_requests for testing.

    class-methods class_teardown.

    class-data _cds_env type ref to if_cds_test_environment.

    class-data _rap_env type ref to if_botd_mockemlapi_bo_test_env.

endclass.
class _lhc_LoggerConfiguration implementation.

  method class_setup.

    _cds_env = cl_cds_test_environment=>create( 'ZP_L4A_MatchingLoggerConfig' ).

    final(root_entities) = value if_botd_types_def=>tt_bdef_root_entities( ( _root_entity ) ).

    final(rap_cfg) = cl_botd_mockemlapi_bo_test_env=>prepare_environment_config( )->set_bdef_dependencies( root_entities )->handle_draft( root_entities ).

    _rap_env = cl_botd_mockemlapi_bo_test_env=>create( rap_cfg ).

  endmethod.
  method setup.

    _cds_env->clear_doubles( ).

    _rap_env->clear_doubles( ).

  endmethod.
  method active_log_level_finds.

    "arrange
    final(some_level) = 99.

    _cds_env->insert_test_data( value _t_configs( ( Id = xco_cp=>uuid( )->value
                                                    Object = '*'
                                                    SubObject = '*'
                                                    ExternalId = '*'
                                                    SpecificityLevel = 0
                                                    LoggingLevel = 1 )
                                                  ( Id = xco_cp=>uuid( )->value
                                                    Object = 'O'
                                                    SubObject = 'S'
                                                    ExternalId = 'E'
                                                    SpecificityLevel = 3
                                                    LoggingLevel = some_level ) ) ).

    data result type table for function result ZR_L4A_LoggerConfig\\LoggerConfiguration~GetActiveLogLevel.

    data failed type response for failed early ZR_L4A_LoggerConfig.

    data reported type response for reported early ZR_L4A_LoggerConfig.

    data o type ref to lhc_LoggerConfiguration.

    create object o for testing.

    "act
    o->GetActiveLogLevel( exporting keys = value #( ( %cid = `something`
                                                      %param = value #( Object = 'O'
                                                                        SubObject = 'S'
                                                                        ExternalId = 'E' ) ) )
                          changing result = result
                                   failed = failed
                                   reported = reported ).

    "assert
    cl_abap_unit_assert=>assert_true( act = xsdbool( result[ 1 ]-%param-Val eq some_level
                                                     and failed is initial
                                                     and reported is initial )
                                      msg = `The most specific entry takes preference over the others` ).

  endmethod.
  method active_log_level_no_finds.

    "arrange
    data result type table for function result ZR_L4A_LoggerConfig\\LoggerConfiguration~GetActiveLogLevel.

    data failed type response for failed early ZR_L4A_LoggerConfig.

    data reported type response for reported early ZR_L4A_LoggerConfig.

    data o type ref to lhc_LoggerConfiguration.

    create object o for testing.

    "act
    o->GetActiveLogLevel( exporting keys = value #( ( %cid = `something`
                                                      %param = value #( Object = 'O'
                                                                        SubObject = 'S'
                                                                        ExternalId = 'E' ) ) )
                          changing result = result
                                   failed = failed
                                   reported = reported ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( result[ 1 ]-%param-Val eq conv zl4a_log_level( zif_l4a_config=>level-vital )
                                               and failed is initial
                                               and reported is initial ) ).

  endmethod.
  method active_log_level_of_user.

    "arrange
    final(some_id) = xco_cp=>uuid( )->value.

    final(some_user) = conv zl4a_user( 'Z' ).

    final(some_level) = 1.

    _cds_env->insert_test_data( value _t_configs( ( Id = some_id
                                                    Object = '*'
                                                    SubObject = '*'
                                                    ExternalId = '*'
                                                    SpecificityLevel = 0
                                                    LoggingLevel = 99 ) ) ).

    "data has to be declared (not types) or the framework explodes
    data input_read type table for read import ZR_L4A_LoggerConfig\\LoggerUserConfiguration.

    data result_read type table for read result ZR_L4A_LoggerConfig\\LoggerUserConfiguration.

    input_read = value #( ( %tky = value #( %key = value #( Up__Id = some_id
                                                            UserName = some_user ) ) ) ).

    result_read = value #( ( %data = value #( %key = value #( Up__Id = some_id
                                                              UserName = some_user )
                                              LoggingLevel = some_level ) ) ).

    final(reader_input_builder) = cl_botd_mockemlapi_bldrfactory=>get_input_config_builder( )->for_read( ).

    final(key_input_cfg_part_read) = reader_input_builder->build_entity_part( 'LoggerUserConfiguration' )->set_instances_for_read( input_read ).

    final(key_input_cfg_read) = reader_input_builder->build_input_for_eml( )->add_entity_part( key_input_cfg_part_read ).

    final(output_cfg_read) = cl_botd_mockemlapi_bldrfactory=>get_output_config_builder( )->for_read( )->build_output_for_eml( )->set_result_for_read( result_read ).

    _rap_env->get_test_double( _root_entity )->configure_call( )->for_read( )->when_input( key_input_cfg_read )->then_set_output( output_cfg_read ).

    data result type table for function result ZR_L4A_LoggerConfig\\LoggerConfiguration~GetActiveLogLevel.

    data failed type response for failed early ZR_L4A_LoggerConfig.

    data reported type response for reported early ZR_L4A_LoggerConfig.

    data o type ref to lhc_LoggerConfiguration.

    create object o for testing.

    "act
    o->GetActiveLogLevel( exporting keys = value #( ( %param = value #( UserName = some_user ) ) )
                          changing result = result
                                   failed = failed
                                   reported = reported ).

    "assert
    cl_abap_unit_assert=>assert_true( act = xsdbool( result[ 1 ]-%param-Val eq some_level
                                                     and failed is initial
                                                     and reported is initial )
                                      msg = `If it exists, the user level takes preference over the global one` ).

  endmethod.
  method active_log_level_two_requests.

    "arrange
    final(some_id) = xco_cp=>uuid( )->value.

    final(some_user) = conv zl4a_user( 'Z' ).

    final(other_user) = conv zl4a_user( 'Y' ).

    final(some_level) = 1.

    final(global_level) = 99.

    _cds_env->insert_test_data( value _t_configs( ( Id = some_id
                                                    Object = '*'
                                                    SubObject = '*'
                                                    ExternalId = '*'
                                                    SpecificityLevel = 0
                                                    LoggingLevel = global_level ) ) ).

    "data has to be declared (not types) or the framework explodes
    data input_read type table for read import ZR_L4A_LoggerConfig\\LoggerUserConfiguration.

    data result_read type table for read result ZR_L4A_LoggerConfig\\LoggerUserConfiguration.

    input_read = value #( ( %tky = value #( %key = value #( Up__Id = some_id
                                                            UserName = other_user ) ) )
                          ( %tky = value #( %key = value #( Up__Id = some_id
                                                            UserName = some_user ) ) ) ).

    result_read = value #( ( %data = value #( %key = value #( Up__Id = some_id
                                                              UserName = some_user )
                                              LoggingLevel = some_level ) ) ).

    final(reader_input_builder) = cl_botd_mockemlapi_bldrfactory=>get_input_config_builder( )->for_read( ).

    final(key_input_cfg_part_read) = reader_input_builder->build_entity_part( 'LoggerUserConfiguration' )->set_instances_for_read( input_read ).

    final(key_input_cfg_read) = reader_input_builder->build_input_for_eml( )->add_entity_part( key_input_cfg_part_read ).

    final(output_cfg_read) = cl_botd_mockemlapi_bldrfactory=>get_output_config_builder( )->for_read( )->build_output_for_eml( )->set_result_for_read( result_read ).

    _rap_env->get_test_double( _root_entity )->configure_call( )->for_read( )->when_input( key_input_cfg_read )->then_set_output( output_cfg_read ).

    data result type table for function result ZR_L4A_LoggerConfig\\LoggerConfiguration~GetActiveLogLevel.

    data failed type response for failed early ZR_L4A_LoggerConfig.

    data reported type response for reported early ZR_L4A_LoggerConfig.

    data o type ref to lhc_LoggerConfiguration.

    create object o for testing.

    "act
    o->GetActiveLogLevel( exporting keys = value #( ( %cid = `other`
                                                      %param = value #( UserName = other_user ) )
                                                    ( %cid = `some`
                                                      %param = value #( UserName = some_user ) ) )
                          changing result = result
                                   failed = failed
                                   reported = reported ).

    "assert
    cl_abap_unit_assert=>assert_true( act = xsdbool( result[ key cid %cid = `other` ]-%param-Val eq global_level
                                                     and result[ key cid %cid = `some` ]-%param-Val eq some_level )
                                      msg = `Every request gets the level of its own user` ).

  endmethod.
  method class_teardown.

    _cds_env->destroy( ).

    _rap_env->destroy( ).

  endmethod.

endclass.

"! Testing ZP_L4A_MatchingLoggerConfig
class _ZP_L4A_MatchingLoggerConfig definition
                                   final
                                   for testing
                                   risk level harmless
                                   duration short.

  private section.

    types _t_configs type standard table of ZR_L4A_LoggerConfig with empty key.

    types _t_matches type standard table of ZP_L4A_MatchingLoggerConfig with empty key.

    class-methods class_setup.

    methods setup.

    methods level_3_matches_all_fields for testing.

    methods level_2_matches_any_ext_id for testing.

    methods level_1_matches_any_sub_obj for testing.

    methods level_0_matches_anything for testing.

    methods wildcard_at_level_3_no_match for testing.

    methods other_object_no_match for testing.

    class-methods class_teardown.

    class-data _env type ref to if_cds_test_environment.

endclass.
class _ZP_L4A_MatchingLoggerConfig implementation.

  method class_setup.

    _env = cl_cds_test_environment=>create( 'ZP_L4A_MatchingLoggerConfig' ).

  endmethod.
  method setup.

    _env->clear_doubles( ).

  endmethod.
  method level_3_matches_all_fields.

    "arrange
    final(some_id) = xco_cp=>uuid( )->value.

    _env->insert_test_data( value _t_configs( ( Id = some_id
                                                Object = 'O1'
                                                SubObject = 'SO1'
                                                ExternalId = 'E1'
                                                SpecificityLevel = 3
                                                LoggingLevel = 99 ) ) ).

    "act
    select *
      from ZP_L4A_MatchingLoggerConfig( Object = 'O1',
                                        SubObject = 'SO1',
                                        ExternalId = 'E1' )
      into table @final(matches). "#EC CI_NOWHERE

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _t_matches( ( Id = some_id
                                                                  LoggingLevel = 99
                                                                  SpecificityLevel = 3 ) )
                                        act = matches ).

  endmethod.
  method level_2_matches_any_ext_id.

    "arrange
    final(some_id) = xco_cp=>uuid( )->value.

    _env->insert_test_data( value _t_configs( ( Id = some_id
                                                Object = 'O1'
                                                SubObject = 'SO1'
                                                ExternalId = '*'
                                                SpecificityLevel = 2
                                                LoggingLevel = 99 ) ) ).

    "act
    select *
      from ZP_L4A_MatchingLoggerConfig( Object = 'O1',
                                        SubObject = 'SO1',
                                        ExternalId = 'E1' )
      into table @final(matches). "#EC CI_NOWHERE

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _t_matches( ( Id = some_id
                                                                  LoggingLevel = 99
                                                                  SpecificityLevel = 2 ) )
                                        act = matches ).

  endmethod.
  method level_1_matches_any_sub_obj.

    "arrange
    final(some_id) = xco_cp=>uuid( )->value.

    _env->insert_test_data( value _t_configs( ( Id = some_id
                                                Object = 'O1'
                                                SubObject = '*'
                                                ExternalId = '*'
                                                SpecificityLevel = 1
                                                LoggingLevel = 99 ) ) ).

    "act
    select *
      from ZP_L4A_MatchingLoggerConfig( Object = 'O1',
                                        SubObject = 'SO1',
                                        ExternalId = 'E1' )
      into table @final(matches). "#EC CI_NOWHERE

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _t_matches( ( Id = some_id
                                                                  LoggingLevel = 99
                                                                  SpecificityLevel = 1 ) )
                                        act = matches ).

  endmethod.
  method level_0_matches_anything.

    "arrange
    final(some_id) = xco_cp=>uuid( )->value.

    _env->insert_test_data( value _t_configs( ( Id = some_id
                                                Object = '*'
                                                SubObject = '*'
                                                ExternalId = '*'
                                                SpecificityLevel = 0
                                                LoggingLevel = 99 ) ) ).

    "act
    select *
      from ZP_L4A_MatchingLoggerConfig( Object = 'O1',
                                        SubObject = 'SO1',
                                        ExternalId = 'E1' )
      into table @final(matches). "#EC CI_NOWHERE

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _t_matches( ( Id = some_id
                                                                  LoggingLevel = 99
                                                                  SpecificityLevel = 0 ) )
                                        act = matches ).

  endmethod.
  method wildcard_at_level_3_no_match.

    "arrange
    _env->insert_test_data( value _t_configs( ( Id = xco_cp=>uuid( )->value
                                                Object = 'O1'
                                                SubObject = 'SO1'
                                                ExternalId = '*'
                                                SpecificityLevel = 3
                                                LoggingLevel = 99 ) ) ).

    "act
    select *
      from ZP_L4A_MatchingLoggerConfig( Object = 'O1',
                                        SubObject = 'SO1',
                                        ExternalId = 'E1' )
      into table @final(matches). "#EC CI_NOWHERE

    "assert
    cl_abap_unit_assert=>assert_initial( matches ).

  endmethod.
  method other_object_no_match.

    "arrange
    _env->insert_test_data( value _t_configs( ( Id = xco_cp=>uuid( )->value
                                                Object = 'O2'
                                                SubObject = '*'
                                                ExternalId = '*'
                                                SpecificityLevel = 1
                                                LoggingLevel = 99 ) ) ).

    "act
    select *
      from ZP_L4A_MatchingLoggerConfig( Object = 'O1',
                                        SubObject = 'SO1',
                                        ExternalId = 'E1' )
      into table @final(matches). "#EC CI_NOWHERE

    "assert
    cl_abap_unit_assert=>assert_initial( matches ).

  endmethod.
  method class_teardown.

    _env->destroy( ).

  endmethod.

endclass.
