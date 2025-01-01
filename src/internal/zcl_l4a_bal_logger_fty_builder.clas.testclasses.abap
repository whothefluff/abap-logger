*"* use this source file for your ABAP unit test classes
class _ definition deferred.

class zcl_l4a_bal_logger_fty_builder definition local friends _.

class _build_step_spy definition ##CLASS_FINAL
                      create public
                      for testing.

  public section.

    interfaces: build_step partially implemented.

    data context_in type ref to build_step_context read-only.

endclass.
class _build_step_spy implementation.

  method build_step~start.

    context_in = i_context.

  endmethod.

endclass.
class _build_step_context_f_spy_stub definition ##CLASS_FINAL
                                     inheriting from build_step_context_f
                                     create public
                                     for testing.

  public section.

    methods constructor
              importing
                i_build_step_context_out type ref to build_step_context.

    methods get redefinition.

    data was_built_in type abap_bool read-only.

    data xco_f_in type ref to if_xco_cp_bal_log_factory read-only.

    data cfg_f_in type ref to zif_l4a_config_fty read-only.

  protected section.

    data _build_step_context_out type ref to build_step_context.

endclass.
class _build_step_context_f_spy_stub implementation.

  method constructor.

    super->constructor( ).

    _build_step_context_out = i_build_step_context_out.

  endmethod.
  method get.

    was_built_in = i_was_built.

    xco_f_in = i_xco_f.

    cfg_f_in = i_cfg_f.

    return _build_step_context_out.

  endmethod.

endclass.

class _build_step_base definition deferred.

class _build_step_base_spy definition ##CLASS_FINAL
                           inheriting from build_step_base
                           create public
                           for testing
                           friends _build_step_base.

  public section.

    methods build_step~next redefinition.

    methods build_step~start redefinition.

    data next_in type ref to build_step read-only.

    data execute_in type ref to build_step_context read-only.

    data start_in type ref to build_step_context read-only.

  protected section.

    methods _execute redefinition.

endclass.
class _build_step_base_spy implementation.

  method build_step~next.

    next_in = i_next_step.

    return super->build_step~next( i_next_step ).

  endmethod.
  method build_step~start.

    start_in = i_context.

    super->build_step~start( i_context ).

  endmethod.
  method _execute.

    execute_in = i_context.

    return.

  endmethod.

endclass.
class _build_step_dummy definition ##CLASS_FINAL
                        create public
                        for testing.

  public section.

    interfaces: build_step partially implemented.

endclass.
class _build_step_dummy implementation.

endclass.
class _ definition
        final
        for testing
        risk level harmless
        duration short.

  private section.

    methods class_constructor_sets_attr for testing.

    methods constructor_sets_attr for testing.

    methods persistent_sets_xco_f for testing.

    methods transient_sets_xco_f for testing.

    methods for_vital_sets_log_cfg_f for testing.

    methods for_notable_sets_log_cfg_f for testing.

    methods for_info_sets_log_cfg_f for testing.

    methods for_debug_sets_log_cfg_f for testing.

    methods for_trace_sets_log_cfg_f for testing.

    methods build_syncs_after_pipeline for testing.

endclass.
class _ implementation.

  method class_constructor_sets_attr.

    "act
    final(o) = new zcl_l4a_bal_logger_fty_builder( value #( ) ).

    "assert
    cl_abap_unit_assert=>assert_not_initial( o->_cfgs ).

  endmethod.
  method constructor_sets_attr.

    "arrange
    final(ff) = cast zcl_l4a_bal_logger_fty_fty( cl_abap_testdouble=>create( 'ZCL_L4A_BAL_LOGGER_FTY_FTY' ) ).

    "act
    final(o) = new zcl_l4a_bal_logger_fty_builder( ff ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = ff
                                        act = o->_factory_factory ).

  endmethod.
  method persistent_sets_xco_f.

    "arrange
    final(f) = cast if_xco_cp_bal_log_factory( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG_FACTORY' ) ).

    final(ff) = cast zcl_l4a_bal_logger_fty_fty( cl_abap_testdouble=>create( 'ZCL_L4A_BAL_LOGGER_FTY_FTY' ) ).

    cl_abap_testdouble=>configure_call( ff )->returning( f ).

    ff->database_f( ).

    final(o) = new zcl_l4a_bal_logger_fty_builder( value #( ) ).

    o->_factory_factory = ff.

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = f
                                        act = cast zcl_l4a_bal_logger_fty_builder( o->zif_l4a_logger_fty_builder~persistent( ) )->_xco_f ).

  endmethod.
  method transient_sets_xco_f.

    "arrange
    final(f) = cast if_xco_cp_bal_log_factory( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG_FACTORY' ) ).

    final(ff) = cast zcl_l4a_bal_logger_fty_fty( cl_abap_testdouble=>create( 'ZCL_L4A_BAL_LOGGER_FTY_FTY' ) ).

    cl_abap_testdouble=>configure_call( ff )->returning( f ).

    ff->memory_f( ).

    final(o) = new zcl_l4a_bal_logger_fty_builder( value #( ) ).

    o->_factory_factory = ff.

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = f
                                        act = cast zcl_l4a_bal_logger_fty_builder( o->zif_l4a_logger_fty_builder~transient( ) )->_xco_f ).

  endmethod.
  method for_vital_sets_log_cfg_f.

    "arrange
    final(o) = new zcl_l4a_bal_logger_fty_builder( value #( ) ).

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = zif_l4a_config=>level-vital
                                        act = cast zcl_l4a_bal_logger_fty_builder( o->zif_l4a_logger_fty_builder~for_vital( ) )->_cfg_f->config( value #( ) )->current_level( ) ).

  endmethod.
  method for_notable_sets_log_cfg_f.

    "arrange
    final(o) = new zcl_l4a_bal_logger_fty_builder( value #( ) ).

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = zif_l4a_config=>level-notable
                                        act = cast zcl_l4a_bal_logger_fty_builder( o->zif_l4a_logger_fty_builder~for_notable( ) )->_cfg_f->config( value #( ) )->current_level( ) ).

  endmethod.
  method for_info_sets_log_cfg_f.

    "arrange
    final(o) = new zcl_l4a_bal_logger_fty_builder( value #( ) ).

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = zif_l4a_config=>level-info
                                        act = cast zcl_l4a_bal_logger_fty_builder( o->zif_l4a_logger_fty_builder~for_info( ) )->_cfg_f->config( value #( ) )->current_level( ) ).

  endmethod.
  method for_debug_sets_log_cfg_f.

    "arrange
    final(o) = new zcl_l4a_bal_logger_fty_builder( value #( ) ).

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = zif_l4a_config=>level-debug
                                        act = cast zcl_l4a_bal_logger_fty_builder( o->zif_l4a_logger_fty_builder~for_debug( ) )->_cfg_f->config( value #( ) )->current_level( ) ).

  endmethod.
  method for_trace_sets_log_cfg_f.

    "arrange
    final(o) = new zcl_l4a_bal_logger_fty_builder( value #( ) ).

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = zif_l4a_config=>level-trace
                                        act = cast zcl_l4a_bal_logger_fty_builder( o->zif_l4a_logger_fty_builder~for_trace( ) )->_cfg_f->config( value #( ) )->current_level( ) ).

  endmethod.
  method build_syncs_after_pipeline.

    "arrange
    final(o) = new zcl_l4a_bal_logger_fty_builder( new zcl_l4a_bal_logger_fty_fty( ) ).

    final(cfg_f) = cast zif_l4a_config_fty( cl_abap_testdouble=>create( 'ZIF_L4A_CONFIG_FTY' ) ).

    o->_cfg_f = cfg_f.

    final(xco_f) = cast if_xco_cp_bal_log_factory( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG_FACTORY' ) ).

    o->_xco_f = xco_f.

    final(was_built) = conv abap_bool( 'J' ) ##OPERATOR[ABAP_BOOL].

    o->_was_built = was_built.

    final(c) = new build_step_context( value #( cfg_f = cast #( cl_abap_testdouble=>create( 'ZIF_L4A_CONFIG_FTY' ) )
                                                xco_f = cast #( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG_FACTORY' ) )
                                                was_built = 'K'
                                                result = cast #( cl_abap_testdouble=>create( 'ZIF_L4A_LOGGER_FTY' ) ) ) ).

    final(f) = new _build_step_context_f_spy_stub( i_build_step_context_out = c ).

    o->_build_pipeline_context_f = f.

    final(p) = new _build_step_spy( ).

    o->_build_pipeline = p.

    "act
    final(r) = o->zif_l4a_logger_fty_builder~build( ).

    "assert
    cl_abap_unit_assert=>assert_true( act = xsdbool( f->cfg_f_in eq cfg_f
                                                     and f->xco_f_in eq xco_f
                                                     and f->was_built_in eq was_built )
                                      msg = 'Pipeline context factory must be called with the attributes'
                                      quit = if_abap_unit_constant=>quit-no ).

    cl_abap_unit_assert=>assert_equals( exp = c
                                        act = p->context_in
                                        msg = 'Pipeline must be called with the result of calling the pipeline context factory'
                                        quit = if_abap_unit_constant=>quit-no ).

    cl_abap_unit_assert=>assert_true( act = xsdbool( c->data-cfg_f eq o->_cfg_f
                                                     and c->data-xco_f eq o->_xco_f
                                                     and c->data-was_built eq o->_was_built )
                                      msg = 'After running the pipeline, the attributes must be updated with the context information'
                                      quit = if_abap_unit_constant=>quit-no ).

    cl_abap_unit_assert=>assert_equals( exp = c->data-result
                                        act = r
                                        msg = 'The result of the pipeline must be returned'
                                        quit = if_abap_unit_constant=>quit-no ).

  endmethod.

endclass.
class _xco_logger_factory definition
                          final
                          for testing
                          risk level harmless
                          duration short.

  private section.

    methods constructor_sets_attr for testing.

    methods logger_returns_object for testing.

endclass.
class _xco_logger_factory implementation.

  method constructor_sets_attr.

    "arrange
    final(cf) = cast zif_l4a_config_fty( cl_abap_testdouble=>create( 'ZIF_L4A_CONFIG_FTY' ) ).

    final(xf) = cast if_xco_cp_bal_log_factory( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG_FACTORY' ) ).

    "act
    final(o) = new xco_logger_factory( i_config_f = cf
                                       i_xco_f = xf ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( o->_config_f = cf
                                               and o->_xco_f = xf ) ).

  endmethod.
  method logger_returns_object.

    "arrange
    final(xf) = cast if_xco_cp_bal_log_factory( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG_FACTORY' ) ).

    final(x) = cast if_xco_cp_bal_log( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG' ) ).

    cl_abap_testdouble=>configure_call( xf )->returning( x )->and_expect( )->is_called_once( ).

    final(k) = value zif_l4a_logger=>t_key( object = 'O' ).

    xf->create( iv_object = k-object
                iv_subobject = k-sub_obj
                iv_external_id = k-ext_id ).

    final(cf) = cast zif_l4a_config_fty( cl_abap_testdouble=>create( 'ZIF_L4A_CONFIG_FTY' ) ).

    final(c) = cast zif_l4a_config( cl_abap_testdouble=>create( 'ZIF_L4A_CONFIG' ) ).

    cl_abap_testdouble=>configure_call( cf )->returning( c )->and_expect( )->is_called_once( ).

    cf->config( k ).

    final(o) = new xco_logger_factory( i_config_f = value #( )
                                       i_xco_f = value #( ) ).

    o->_xco_f = xf.

    o->_config_f = cf.

    "act & assert
    cl_abap_unit_assert=>assert_bound( o->zif_l4a_logger_fty~logger( k ) ).

    cl_abap_testdouble=>verify_expectations( xf ).

    cl_abap_testdouble=>verify_expectations( cf ).

  endmethod.

endclass.
class _build_step_context definition
                          final
                          for testing
                          risk level harmless
                          duration short.

  private section.

    methods constructor_sets_attr for testing.

endclass.
class _build_step_context implementation.

  method constructor_sets_attr.

    "arrange
    final(d) = value build_step_context=>t_data( was_built = 'H'
                                                 cfg_f = cast #( cl_abap_testdouble=>create( 'ZIF_L4A_CONFIG_FTY' ) ) ).

    "act
    final(o) = new build_step_context( d ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = d
                                        act = o->data ).

  endmethod.

endclass.
class _build_step_context_f definition
                            final
                            for testing
                            risk level harmless
                            duration short.

  private section.

    methods get_returns_object for testing.

endclass.
class _build_step_context_f implementation.

  method get_returns_object.

    "arrange
    final(data) = value build_step_context=>t_data( cfg_f = cast #( cl_abap_testdouble=>create( 'ZIF_L4A_CONFIG_FTY' ) )
                                                    was_built = 'Z'
                                                    xco_f = cast #( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG_FACTORY' ) ) ).

    "act
    final(ctx) = new build_step_context_f( )->get( i_cfg_f = data-cfg_f
                                                   i_was_built = data-was_built
                                                   i_xco_f = data-xco_f ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = data
                                        act = ctx->data ).

  endmethod.

endclass.
class _build_step_base definition
                       final
                       for testing
                       risk level harmless
                       duration short.

  private section.

    methods next_sets_attr for testing.

    methods start_calls_code for testing.

endclass.
class _build_step_base implementation.

  method next_sets_attr.

    "arrange
    final(o) = new _build_step_base_spy( ).

    final(n) = new _build_step_dummy( ).

    "act
    o->next( n ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = n
                                        act = cast _build_step_base_spy( o->next( n ) )->next_in ).

  endmethod.
  method start_calls_code.

    "arrange
    final(o) = new _build_step_base_spy( ).

    final(n) = new _build_step_base_spy( ).

    o->_next = n.

    final(c) = new build_step_context( value #( ) ).

    "act
    o->build_step~start( c ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( o->execute_in eq c
                                               and cast _build_step_base_spy( o->_next )->start_in eq c ) ).

  endmethod.

endclass.
class _not_built_check definition
                       final
                       for testing
                       risk level harmless
                       duration short.

  private section.

    methods throws for testing.

    methods does_not_throw for testing.

endclass.
class _not_built_check implementation.

  method does_not_throw.

    "arrange
    final(o) = cast build_step( new not_built_check( ) ).

    final(c) = new build_step_context( value #( was_built = abap_false ) ).

    "act
    try.

      o->start( c ).

    catch zcx_l4a_logger_fty_builder into final(e) ##NO_HANDLER.

    endtry.

    "assert
    cl_abap_unit_assert=>assert_not_bound( e ).

  endmethod.
  method throws.

    "arrange
    final(o) = cast build_step( new not_built_check( ) ).

    final(c) = new build_step_context( value #( was_built = abap_true ) ).

    "act
    try.

      o->start( c ).

    catch zcx_l4a_logger_fty_builder into final(e) ##NO_HANDLER.

    endtry.

    "assert
    cl_abap_unit_assert=>assert_bound( e ).

  endmethod.

endclass.
class _readiness_check definition
                       final
                       for testing
                       risk level harmless
                       duration short.

  private section.

    methods throws for testing.

    methods does_not_throw for testing.

endclass.
class _readiness_check implementation.

  method does_not_throw.

    "arrange
    final(o) = cast build_step( new readiness_check( ) ).

    final(c) = new build_step_context( value #( xco_f = cast #( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG_FACTORY' ) )
                                                cfg_f = cast #( cl_abap_testdouble=>create( 'ZIF_L4A_CONFIG_FTY' ) ) ) ).

    "act
    try.

      o->start( c ).

    catch zcx_l4a_logger_fty_builder into final(e) ##NO_HANDLER.

    endtry.

    "assert
    cl_abap_unit_assert=>assert_not_bound( e ).

  endmethod.
  method throws.

    "arrange
    final(o) = cast build_step( new readiness_check( ) ).

    final(c) = new build_step_context( value #( xco_f = value #( )
                                                cfg_f = value #( ) ) ).

    "act
    try.

      o->start( c ).

    catch zcx_l4a_logger_fty_builder into final(e) ##NO_HANDLER.

    endtry.

    "assert
    cl_abap_unit_assert=>assert_bound( e ).

  endmethod.

endclass.
class _factory_creation definition
                        final
                        for testing
                        risk level harmless
                        duration short.

  private section.

    methods factory_creation_sets_in_ctx for testing.

endclass.
class _factory_creation implementation.

  method factory_creation_sets_in_ctx.

    "arrange
    final(c) = new build_step_context( value #( ) ).

    final(o) = cast build_step( new factory_creation( ) ).

    "act
    o->start( c ).

    "assert
    cl_abap_unit_assert=>assert_bound( c->data-result ).

  endmethod.

endclass.

class _invalidation definition
                    final
                    for testing
                    risk level harmless
                    duration short.

  private section.

    methods context_gets_updated for testing.

endclass.
class _invalidation implementation.

  method context_gets_updated.

    "arrange
    final(o) = cast build_step( new invalidation( ) ).

    final(r) = cast zif_l4a_logger_fty( cl_abap_testdouble=>create( 'ZIF_L4A_LOGGER_FTY' ) ).

    final(c) = new build_step_context( value #( xco_f = cast #( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG_FACTORY' ) )
                                                cfg_f = cast #( cl_abap_testdouble=>create( 'ZIF_L4A_CONFIG_FTY' ) )
                                                was_built = abap_false
                                                result = r ) ).

    "act
    o->start( c ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( c->data-was_built eq abap_true
                                               and c->data-xco_f is not bound
                                               and c->data-cfg_f is not bound
                                               and c->data-result eq r ) ).

  endmethod.

endclass.
