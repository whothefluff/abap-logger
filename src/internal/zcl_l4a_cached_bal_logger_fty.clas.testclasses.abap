*"* use this source file for your ABAP unit test classes
class _stub definition ##CLASS_FINAL
            inheriting from zcl_l4a_cached_bal_logger_fty
            create public
            for testing.

  public section.

    methods constructor
              importing
                i_cache type ref to zcl_l4a_logger_cache optional
                i_xco_f type ref to if_xco_cp_bal_log_factory optional
                i_config_f type ref to zif_l4a_config_fty optional
                i_create_result type ref to zif_l4a_logger.

    methods create redefinition.

  protected section.

    data _create_result type ref to zif_l4a_logger.

endclass.
class _stub implementation.

  method constructor.

    super->constructor( i_cache = i_cache
                        i_config_f = i_config_f
                        i_xco_f = i_xco_f ).

    _create_result = i_create_result.

  endmethod.
  method create.

    return _create_result.

  endmethod.

endclass.

class _ definition deferred.

class zcl_l4a_cached_bal_logger_fty definition local friends _.

class _ definition
        final
        for testing
        risk level harmless
        duration short.

  private section.

    methods constructor_sets_attr for testing.

    methods logger_returns_cached_if_found for testing.

    methods logger_dels_crea_if_not_found for testing.

    "! Technically, not a unit test
    methods create_returns_new for testing.

endclass.
class _ implementation.

  method constructor_sets_attr.

    "arrange
    final(ca) = new zcl_l4a_logger_cache( ).

    final(cf) = cast zif_l4a_config_fty( cl_abap_testdouble=>create( 'ZIF_L4A_CONFIG_FTY' ) ).

    final(xf) = cast if_xco_cp_bal_log_factory( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG_FACTORY' ) ).

    "act
    final(o) = new zcl_l4a_cached_bal_logger_fty( i_cache = ca
                                                  i_config_f = cf
                                                  i_xco_f = xf ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( ca eq o->_cache
                                               and cf eq o->_config_f
                                               and xf eq o->_xco_f ) ).

  endmethod.
  method logger_returns_cached_if_found.

    "arrange
    final(existing_lg_k) = value zif_l4a_logger=>t_key( object = 'J1' ).

    final(existing_lg) = cast zif_l4a_logger( cl_abap_testdouble=>create( 'ZIF_L4A_LOGGER' ) ).

    final(ca) = cast zcl_l4a_logger_cache( cl_abap_testdouble=>create( 'ZCL_L4A_LOGGER_CACHE' ) ).

    cl_abap_testdouble=>configure_call( ca )->returning( existing_lg ).

    ca->get( existing_lg_k ).

    cl_abap_testdouble=>configure_call( ca )->returning( abap_true ).

    ca->exists( existing_lg_k ).

    final(o) = new zcl_l4a_cached_bal_logger_fty( i_cache = value #( )
                                                  i_config_f = value #( )
                                                  i_xco_f = value #( ) ).

    o->_cache = ca.

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = existing_lg
                                        act = o->zif_l4a_logger_fty~logger( existing_lg_k ) ).

  endmethod.
  method logger_dels_crea_if_not_found.

    "arrange
    final(new_lg_k) = value zif_l4a_logger=>t_key( object = 'J1' ).

    final(new_lg) = cast zif_l4a_logger( cl_abap_testdouble=>create( 'ZIF_L4A_LOGGER' ) ).

    final(ca) = cast zcl_l4a_logger_cache( cl_abap_testdouble=>create( 'ZCL_L4A_LOGGER_CACHE' ) ).

    cl_abap_testdouble=>configure_call( ca )->returning( new_lg ).

    ca->add( new_lg ).

    cl_abap_testdouble=>configure_call( ca )->returning( abap_false ).

    ca->exists( new_lg_k ).

    final(o) = new _stub( i_cache = ca
                          i_create_result = new_lg ).

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = new_lg
                                        act = o->zif_l4a_logger_fty~logger( new_lg_k ) ).

  endmethod.
  method create_returns_new.

    "arrange
    final(cf) = cast zif_l4a_config_fty( cl_abap_testdouble=>create( 'ZIF_L4A_CONFIG_FTY' ) ).

    final(c) = cast zif_l4a_config( cl_abap_testdouble=>create( 'ZIF_L4A_CONFIG' ) ).

    cl_abap_testdouble=>configure_call( cf )->returning( c )->and_expect( )->is_called_once( ).

    final(k) = value zif_l4a_logger=>t_key( object = 'O'
                                            sub_obj = 'S'
                                            ext_id = 'E' ).

    cf->config( k ).

    final(xf) = cast if_xco_cp_bal_log_factory( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG_FACTORY' ) ).

    final(x) = cast if_xco_cp_bal_log( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG' ) ).

    cl_abap_testdouble=>configure_call( xf )->returning( x )->and_expect( )->is_called_once( ).

    xf->create( iv_object = k-object
                iv_subobject = k-sub_obj
                iv_external_id = k-ext_id ).

    final(o) = new zcl_l4a_cached_bal_logger_fty( i_cache = value #( )
                                                  i_config_f = cf
                                                  i_xco_f = xf ).

    "act
    final(lg) = o->create( k ).

    "assert
    cl_abap_unit_assert=>assert_bound( lg ).

    cl_abap_testdouble=>verify_expectations( cf ).

    cl_abap_testdouble=>verify_expectations( xf ).

  endmethod.

endclass.
