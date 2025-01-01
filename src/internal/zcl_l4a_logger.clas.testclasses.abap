*"* use this source file for your ABAP unit test classes
class _xco_app_log_object definition ##CLASS_FINAL
                          create public
                          for testing.

  public section.

    interfaces: if_xco_application_log_object partially implemented.

    methods constructor
              importing
                i_name like if_xco_application_log_object=>name.

endclass.
class _xco_app_log_object implementation.

  method constructor.

    if_xco_application_log_object~name = i_name.

  endmethod.

endclass.
class _xco_app_log_subobject definition ##CLASS_FINAL
                             create public
                             for testing.

  public section.

    interfaces: if_xco_aplo_subobject partially implemented.

    methods constructor
              importing
                i_name type if_xco_aplo_subobject=>tv_name.

endclass.
class _xco_app_log_subobject implementation.

  method constructor.

    if_xco_aplo_subobject~name = i_name.

  endmethod.

endclass.
class _xco_cp_bal_log_stub definition ##CLASS_FINAL
                           create public
                           for testing.

  public section.

    interfaces: if_xco_cp_bal_log partially implemented.

    methods constructor
              importing
                i_header type ref to if_xco_cp_bal_log_header optional
                i_handle like if_xco_cp_bal_log=>handle optional.

endclass.
class _xco_cp_bal_log_stub implementation.

  method constructor.

    if_xco_cp_bal_log~header = i_header.

    if_xco_cp_bal_log~handle = i_handle.

  endmethod.

endclass.
class _spy definition ##CLASS_FINAL
           inheriting from zcl_l4a_logger
           create public
           for testing.

  public section.

    types: begin of t_add_msgs_args,
             msgs type zif_l4a_logger=>t_messages,
             level type zcl_l4a_logger=>t_level,
           end of t_add_msgs_args.

    methods constructor.

    methods add_msgs redefinition.

    data add_msgs_args type _spy=>t_add_msgs_args read-only.

endclass.
class _spy implementation.

  method add_msgs.

    add_msgs_args = value #( msgs = i_msgs
                             level = i_level ).

  endmethod.
  method constructor.

    super->constructor( i_appender = value #( )
                        i_config = value #( )
                        i_handle = value #( )
                        i_key = value #( ) ).

  endmethod.

endclass.
class _stub definition ##CLASS_FINAL
            inheriting from zcl_l4a_logger
            create public
            for testing.

  public section.

    methods constructor
              importing
                i_is_enabled_for_level_result type xsdboolean.

    methods is_enabled_for_level redefinition.

  protected section.

    data _is_enabled_for_level_result type xsdboolean.

endclass.
class _stub implementation.

  method constructor.

    super->constructor( i_appender = value #( )
                        i_config = value #( )
                        i_handle = value #( )
                        i_key = value #( ) ).

    _is_enabled_for_level_result = i_is_enabled_for_level_result.

  endmethod.
  method is_enabled_for_level.

    return _is_enabled_for_level_result.

  endmethod.

endclass.
class _appender_spy definition ##CLASS_FINAL
                    inheriting from zcl_l4a_logger
                    create public
                    for testing.

  public section.

    interfaces: zif_l4a_appender partially implemented.

    methods constructor.

  protected section.

    data _appended_events type zcl_l4a_logger=>t_events.

endclass.
class _appender_spy implementation.

  method constructor.

    super->constructor( i_appender = value #( )
                        i_config = value #( )
                        i_handle = value #( )
                        i_key = value #( ) ).

  endmethod.
  method zif_l4a_appender~append.

    _appended_events = value #( base _appended_events
                                ( i_event ) ).

  endmethod.
  method zif_l4a_appender~events.

    return _appended_events.

  endmethod.

endclass.

class _ definition deferred.

class zcl_l4a_logger definition local friends _.

class _ definition
        final
        for testing
        risk level harmless
        duration short.

  private section.

    methods constr_sets_attr for testing.

    methods key_rets_attr for testing.

    methods handle_rets_attr for testing.

    methods vital_calls_add_msgs for testing.

    methods notable_calls_add_msgs for testing.

    methods info_calls_add_msgs for testing.

    methods debug_calls_add_msgs for testing.

    methods trace_calls_add_msgs for testing.

    methods add_msgs_calls_appender for testing.

    methods add_msgs_low_lvl_ignores_apdr for testing.

    methods is_vital_en_calls_is_en_f_lvl for testing.

    methods is_notabl_en_calls_is_en_f_lvl for testing.

    methods is_info_en_calls_is_en_f_lvl for testing.

    methods is_debug_en_calls_is_en_f_lvl for testing.

    methods is_trace_en_calls_is_en_f_lvl for testing.

    methods is_enable_for_level_reads_cfg for testing.

endclass.
class _ implementation.

  method constr_sets_attr.

    "arrange
    final(c) = cast zif_l4a_config( cl_abap_testdouble=>create( 'ZIF_L4A_CONFIG' ) ).

    final(a) = cast zif_l4a_appender( cl_abap_testdouble=>create( 'ZIF_L4A_APPENDER' ) ).

    final(h) = conv zif_l4a_logger=>t_handle( xco_cp=>uuid( )->value ).

    final(k) = value zif_l4a_logger=>t_key( object = 'O'
                                            sub_obj = 'S' ).

    "act
    final(o) = new zcl_l4a_logger( i_config = c
                                   i_appender = a
                                   i_handle = h
                                   i_key = k ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( c eq o->_config
                                               and a eq o->_appender
                                               and h eq o->_handle
                                               and k eq o->_key ) ).

  endmethod.
  method key_rets_attr.

    "arrange
    final(key) = value zif_l4a_logger=>t_key( object = 'J1'
                                              sub_obj = 'S1'
                                              ext_id = 'E1' ).

    final(o) = new zcl_l4a_logger( i_config = value #( )
                                   i_appender = value #( )
                                   i_handle = value #( )
                                   i_key = value #( ) ).

    o->_key = key.

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = key
                                        act = o->zif_l4a_logger~key( ) ).

  endmethod.
  method handle_rets_attr.

    "arrange
    final(h) = conv zif_l4a_logger=>t_handle( xco_cp=>uuid( )->value ).

    final(o) = new zcl_l4a_logger( i_config = value #( )
                                   i_appender = value #( )
                                   i_handle = value #( )
                                   i_key = value #( ) ).

    o->_handle = h.

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = h
                                        act = o->zif_l4a_logger~handle( ) ).

  endmethod.
  method vital_calls_add_msgs.

    "arrange
    final(args) = value _spy=>t_add_msgs_args( msgs = value #( )
                                               level = zif_l4a_config=>level-vital ).

    final(o) = new _spy( ).

    "act
    o->zif_l4a_logger~vital( args-msgs ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = args
                                        act = o->add_msgs_args ).

  endmethod.
  method notable_calls_add_msgs.

    "arrange
    final(args) = value _spy=>t_add_msgs_args( msgs = value #( )
                                               level = zif_l4a_config=>level-notable ).

    final(o) = new _spy( ).

    "act
    o->zif_l4a_logger~notable( args-msgs ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = args
                                        act = o->add_msgs_args ).

  endmethod.
  method info_calls_add_msgs.

    "arrange
    final(args) = value _spy=>t_add_msgs_args( msgs = value #( )
                                               level = zif_l4a_config=>level-info ).

    final(o) = new _spy( ).

    "act
    o->zif_l4a_logger~info( args-msgs ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = args
                                        act = o->add_msgs_args ).

  endmethod.
  method debug_calls_add_msgs.

    "arrange
    final(args) = value _spy=>t_add_msgs_args( msgs = value #( )
                                               level = zif_l4a_config=>level-debug ).

    final(o) = new _spy( ).

    "act
    o->zif_l4a_logger~debug( args-msgs ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = args
                                        act = o->add_msgs_args ).

  endmethod.
  method trace_calls_add_msgs.

    "arrange
    final(args) = value _spy=>t_add_msgs_args( msgs = value #( )
                                               level = zif_l4a_config=>level-trace ).

    final(o) = new _spy( ).

    "act
    o->zif_l4a_logger~trace( args-msgs ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = args
                                        act = o->add_msgs_args ).

  endmethod.
  method add_msgs_calls_appender.

    types e type zif_l4a_appender=>t_events.

    "arrange
    final(this_method) = value string_table( ( `CL_AUNIT_TEST_CLASS [system]    invoke_test_method [method]` ) ). "since the test method is in this global class, we need to check against the first DIFFERENT class

    final(o) = cast zcl_l4a_logger( new _stub( i_is_enabled_for_level_result = abap_true ) ).

    final(l) = value zcl_l4a_logger=>t_level( ).

    final(a) = new _appender_spy( ).

    o->_appender = a.

    final(random_int) = cl_abap_random_int=>create( seed = cl_abap_context_info=>get_system_date( ) + cl_abap_context_info=>get_system_time( )
                                                    min = 2
                                                    max = 10 )->get_next( ).

    final(ms) = value zif_l4a_logger=>t_messages( for i = 0 until i eq random_int
                                                      ( cast #( cl_abap_testdouble=>create( 'IF_ABAP_BEHV_MESSAGE' ) ) ) ).

    final(before_act) = utclong_current( ).

    "act
    o->add_msgs( i_msgs = ms
                 i_level = l ).

    final(after_act) = utclong_current( ).

    "assert
    final(e) = o->_appender->events( ).

    new zcl_l4a_logger( i_appender = value #( )
                        i_config = cast zif_l4a_config( cl_abap_testdouble=>create( 'ZIF_L4A_CONFIG' ) )
                        i_handle = value #( )
                        i_key = value #( ) )->zif_l4a_logger~debug( value #( ) ).

    cl_abap_unit_assert=>assert_true( act = xsdbool( lines( value e( for <m> in ms index into i
                                                                     ( lines of cond #( let previous_e = value #( e[ i - 1 ] optional ) in
                                                                                        when e[ i ]->logger_handle( ) eq o->_handle
                                                                                             and e[ i ]->level( ) eq l
                                                                                             and e[ i ]->instant( ) between before_act and after_act
                                                                                             and cond #( when previous_e is bound
                                                                                                         then xsdbool( e[ i ]->instant( ) gt previous_e->instant( ) )
                                                                                                         else abap_true ) eq abap_true
                                                                                             and e[ i ]->message( ) eq <m>
                                                                                             and e[ i ]->source( )->to->position( 1 )->as_text( xco_cp_call_stack=>format->adt( ) )->get_lines( )->value eq this_method
                                                                                        then value #( ( e[ i ] ) ) ) ) ) ) eq lines( e ) )
                                      msg = 'The appender should have as many events as messages were supplied' ).

  endmethod.
  method add_msgs_low_lvl_ignores_apdr.

    "arrange
    final(o) = cast zcl_l4a_logger( new _stub( i_is_enabled_for_level_result = abap_false ) ).

    final(l) = value zcl_l4a_logger=>t_level( ).

    final(a) = cast zif_l4a_appender( cl_abap_testdouble=>create( 'ZIF_L4A_APPENDER' ) ).

    cl_abap_testdouble=>configure_call( a )->ignore_all_parameters( )->and_expect( )->is_never_called( ).

    a->append( value #( ) ).

    o->_appender = a.

    final(random_int) = cl_abap_random_int=>create( seed = cl_abap_context_info=>get_system_date( ) + cl_abap_context_info=>get_system_time( )
                                                    min = 2
                                                    max = 10 )->get_next( ).

    final(ms) = value zif_l4a_logger=>t_messages( for i = 0 until i eq random_int
                                                      ( cast #( cl_abap_testdouble=>create( 'IF_ABAP_BEHV_MESSAGE' ) ) ) ).

    "act
    o->add_msgs( i_msgs = ms
                 i_level = l ).

    "assert
    cl_abap_testdouble=>verify_expectations( a ).

  endmethod.
  method is_vital_en_calls_is_en_f_lvl.

    "arrange
    final(result) = 'E'.

    final(o) = cast zcl_l4a_logger( new _stub( i_is_enabled_for_level_result = result ) ).

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = result
                                        act = o->zif_l4a_logger~is_vital_enabled( ) ).

  endmethod.
  method is_notabl_en_calls_is_en_f_lvl.

    "arrange
    final(result) = 'W'.

    final(o) = cast zcl_l4a_logger( new _stub( i_is_enabled_for_level_result = result ) ).

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = result
                                        act = o->zif_l4a_logger~is_notable_enabled( ) ).

  endmethod.
  method is_info_en_calls_is_en_f_lvl.

    "arrange
    final(result) = 'I'.

    final(o) = cast zcl_l4a_logger( new _stub( i_is_enabled_for_level_result = result ) ).

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = result
                                        act = o->zif_l4a_logger~is_info_enabled( ) ).

  endmethod.
  method is_debug_en_calls_is_en_f_lvl.

    "arrange
    final(result) = 'D'.

    final(o) = cast zcl_l4a_logger( new _stub( i_is_enabled_for_level_result = result ) ).

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = result
                                        act = o->zif_l4a_logger~is_debug_enabled( ) ).

  endmethod.
  method is_trace_en_calls_is_en_f_lvl.

    "arrange
    final(result) = 'T'.

    final(o) = cast zcl_l4a_logger( new _stub( i_is_enabled_for_level_result = result ) ).

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = result
                                        act = o->zif_l4a_logger~is_trace_enabled( ) ).

  endmethod.
  method is_enable_for_level_reads_cfg.

    types levels type standard table of zif_l4a_config=>t_level with empty key.

    "arrange
    final(c) = cast zif_l4a_config( cl_abap_testdouble=>create( 'ZIF_L4A_CONFIG' ) ).

    final(all_levels) = value levels( ( zif_l4a_config=>level-trace )
                                      ( zif_l4a_config=>level-debug )
                                      ( zif_l4a_config=>level-info )
                                      ( zif_l4a_config=>level-notable )
                                      ( zif_l4a_config=>level-vital ) ).

    final(random_idx) = cl_abap_random_int=>create( seed = cl_abap_context_info=>get_system_date( ) + cl_abap_context_info=>get_system_time( )
                                                    min = 1
                                                    max = lines( all_levels ) )->get_next( ).

    final(config_level) = all_levels[ random_idx ].

    cl_abap_testdouble=>configure_call( c )->returning( config_level ).

    c->current_level( ).

    final(o) = new zcl_l4a_logger( i_config = value #( )
                                   i_appender = value #( )
                                   i_handle = value #( )
                                   i_key = value #( ) ).

    o->_config = c.

    "act & assert
    loop at all_levels reference into final(test_level).

      final(expected) = xsdbool( test_level->* ge config_level ).

      cl_abap_unit_assert=>assert_equals( exp = expected
                                          act = o->is_enabled_for_level( test_level->* )
                                          msg = |Level { test_level->* } should { cond #( when expected eq abap_true then `be` else `not be` ) } enabled when config level is { config_level }|
                                          quit = if_abap_unit_constant=>quit-no ) ##TYPE.

    endloop.

  endmethod.

endclass.
