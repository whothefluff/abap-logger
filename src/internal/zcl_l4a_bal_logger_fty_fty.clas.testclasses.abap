*"* use this source file for your ABAP unit test classes
class _ definition deferred.

class zcl_l4a_bal_logger_fty_fty definition local friends _.

class _ definition
        final
        for testing
        risk level harmless
        duration short.

  private section.

    methods class_constructor_sets_attr for testing.

    methods database_f_rets_o for testing.

    methods memory_f_rets_o for testing.

endclass.
class _ implementation.

  method class_constructor_sets_attr.

    "act
    final(o) = new zcl_l4a_bal_logger_fty_fty( ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( o->_database_f is bound
                                               and o->_memory_f is bound ) ).

  endmethod.
  method database_f_rets_o.

    "arrange
    final(o) = new zcl_l4a_bal_logger_fty_fty( ).

    final(f) = cast if_xco_cp_bal_log_factory( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG_FACTORY' ) ).

    o->_database_f = f.

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = f
                                        act = o->database_f( ) ).

  endmethod.
  method memory_f_rets_o.

    "arrange
    final(o) = new zcl_l4a_bal_logger_fty_fty( ).

    final(f) = cast if_xco_cp_bal_log_factory( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG_FACTORY' ) ).

    o->_memory_f = f.

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = f
                                        act = o->memory_f( ) ).

  endmethod.

endclass.
