*"* use this source file for your ABAP unit test classes
class _stub definition ##CLASS_FINAL
            inheriting from zcl_l4a_logger_cache
            create public
            for testing.

  public section.

    methods constructor
              importing
                i_get_result type ref to zif_l4a_logger.

    methods get redefinition.

  protected section.

    data _get_result type ref to zif_l4a_logger.

endclass.
class _stub implementation.

  method constructor.

    super->constructor( ).

    _get_result = i_get_result.

  endmethod.
  method get.

    return _get_result.

  endmethod.

endclass.

class _ definition deferred.

class zcl_l4a_logger_cache definition local friends _.

class _ definition
        final
        for testing
        risk level harmless
        duration short.

  private section.

    methods setup.

    methods add_adds_if_not_found for testing.

    methods add_does_not_add_if_found for testing.

    methods get_returns_found_if_found for testing.

    methods get_throws_exc_if_not_found for testing.

    methods exists_rets_true_if_found for testing.

    methods exists_rets_false_if_not_found for testing.

endclass.
class _ implementation.

  method setup.

    zcl_l4a_logger_cache=>_data = value #( ).

  endmethod.
  method add_adds_if_not_found.

    "arrange
    final(lgr_k) = value zif_l4a_logger=>t_key( object = 'J1' ).

    final(lgr) = cast zif_l4a_logger( cl_abap_testdouble=>create( 'ZIF_L4A_LOGGER' ) ).

    cl_abap_testdouble=>configure_call( lgr )->returning( lgr_k ).

    lgr->key( ).

    final(o) = cast zcl_l4a_logger_cache( new _stub( i_get_result = lgr ) ).

    o->_data = value #( ).

    final(expected) = value zcl_l4a_logger_cache=>t_map( ( key = lgr_k
                                                           ref = lgr ) ).

    "act & assert
    cl_abap_unit_assert=>assert_true( xsdbool( lgr eq o->add( lgr )
                                               and o->_data eq expected ) ).

  endmethod.
  method add_does_not_add_if_found.

    "arrange
    final(common_key) = value zif_l4a_logger=>t_key( object = 'J1' ).

    final(lgr) = cast zif_l4a_logger( cl_abap_testdouble=>create( 'ZIF_L4A_LOGGER' ) ).

    cl_abap_testdouble=>configure_call( lgr )->returning( common_key ).

    lgr->key( ).

    final(o) = cast zcl_l4a_logger_cache( new _stub( i_get_result = lgr ) ).

    o->_data = value #( ( key = common_key
                          ref = lgr ) ).

    final(expected) = value zcl_l4a_logger_cache=>t_map( ( key = common_key
                                                           ref = lgr ) ).

    final(dupl_lgr_key) = common_key.

    final(dupl_lgr) = cast zif_l4a_logger( cl_abap_testdouble=>create( 'ZIF_L4A_LOGGER' ) ).

    cl_abap_testdouble=>configure_call( dupl_lgr )->returning( dupl_lgr_key ).

    dupl_lgr->key( ).

    "act & assert
    cl_abap_unit_assert=>assert_true( xsdbool( lgr eq o->add( dupl_lgr )
                                               and o->_data eq expected ) ).

  endmethod.
  method exists_rets_true_if_found.

    "arrange
    final(lgr_k) = value zif_l4a_logger=>t_key( object = 'J1' ).

    final(lgr) = cast zif_l4a_logger( cl_abap_testdouble=>create( 'ZIF_L4A_LOGGER' ) ).

    cl_abap_testdouble=>configure_call( lgr )->returning( lgr_k ).

    lgr->key( ).

    final(o) = new zcl_l4a_logger_cache( ).

    o->_data = value #( ( key = lgr_k
                          ref = lgr ) ).

    "act & assert
    cl_abap_unit_assert=>assert_true( o->exists( lgr_k ) ).

  endmethod.
  method exists_rets_false_if_not_found.

    "arrange
    final(lgr_k) = value zif_l4a_logger=>t_key( object = 'J1' ).

    final(o) = new zcl_l4a_logger_cache( ).

    o->_data = value #( ).

    "act & assert
    cl_abap_unit_assert=>assert_false( o->exists( lgr_k ) ).

  endmethod.
  method get_returns_found_if_found.

    "arrange
    final(lgr_k) = value zif_l4a_logger=>t_key( object = 'J1' ).

    final(lgr) = cast zif_l4a_logger( cl_abap_testdouble=>create( 'ZIF_L4A_LOGGER' ) ).

    cl_abap_testdouble=>configure_call( lgr )->returning( lgr_k ).

    lgr->key( ).

    final(o) = new zcl_l4a_logger_cache( ).

    o->_data = value #( ( key = lgr_k
                          ref = lgr ) ).

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = lgr
                                        act = o->get( lgr_k ) ).

  endmethod.
  method get_throws_exc_if_not_found.

    "arrange
    final(lgr_k) = value zif_l4a_logger=>t_key( object = 'J1' ).

    final(o) = new zcl_l4a_logger_cache( ).

    o->_data = value #( ).

    "act
    try.

      o->get( lgr_k ).

    catch cx_sy_itab_line_not_found into final(e) ##NO_HANDLER.

    endtry.

    "assert
    cl_abap_unit_assert=>assert_bound( e ).

  endmethod.

endclass.
