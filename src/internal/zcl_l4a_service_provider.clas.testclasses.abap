*"* use this source file for your ABAP unit test classes
class _ definition deferred.

class zcl_l4a_service_provider definition local friends _.

class _ definition
        final
        for testing
        risk level harmless
        duration short.

  private section.

    methods constructor_sets_attr for testing.

    methods logger_factory_returns_attr for testing.

endclass.
class _ implementation.

  method constructor_sets_attr.

    "arrange
    final(f) = cast zif_l4a_logger_fty( cl_abap_testdouble=>create( 'ZIF_L4A_LOGGER_FTY' ) ).

    "act
    final(o) = new zcl_l4a_service_provider( f ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = f
                                        act = o->_factory ).

  endmethod.
  method logger_factory_returns_attr.

    "arrange
    final(f) = cast zif_l4a_logger_fty( cl_abap_testdouble=>create( 'ZIF_L4A_LOGGER_FTY' ) ).

    final(o) = new zcl_l4a_service_provider( value #( ) ).

    o->_factory = f.

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = f
                                        act = o->zif_l4a_service_provider~logger_factory( ) ).

  endmethod.

endclass.
