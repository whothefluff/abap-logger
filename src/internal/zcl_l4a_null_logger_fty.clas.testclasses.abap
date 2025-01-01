*"* use this source file for your ABAP unit test classes
class _ definition deferred.

class zcl_l4a_null_logger_fty definition local friends _.

class _ definition
        final
        for testing
        risk level harmless
        duration short.

  private section.

    methods class_constructor_sets_attr for testing.

    methods logger_rets_attr for testing.

endclass.
class _ implementation.

  method class_constructor_sets_attr.

    "act
    final(o) = new zcl_l4a_null_logger_fty( ).

    "assert
    cl_abap_unit_assert=>assert_bound( o->instance ).

  endmethod.
  method logger_rets_attr.

    "arrange
    final(o) = new zcl_l4a_null_logger_fty( ).

    final(l) = cast zif_l4a_logger( cl_abap_testdouble=>create( 'ZIF_L4A_LOGGER' ) ).

    o->instance = l.

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = l
                                        act = o->zif_l4a_logger_fty~logger( value #( ) ) ).

  endmethod.

endclass.
