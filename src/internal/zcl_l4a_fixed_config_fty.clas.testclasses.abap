*"* use this source file for your ABAP unit test classes
class _ definition deferred.

class zcl_l4a_fixed_config_fty definition local friends _.

class _ definition
        final
        for testing
        risk level harmless
        duration short.

  private section.

    methods constructor_sets_attr for testing.

    methods config_rets_o_w_equiv_config for testing.

endclass.
class _ implementation.

  method constructor_sets_attr.

    "arrange
    final(l) = zif_l4a_config=>level-debug.

    "act
    final(o) = new zcl_l4a_fixed_config_fty( l ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = l
                                        act = o->_config->current_level( ) ).

  endmethod.
  method config_rets_o_w_equiv_config.

    "arrange
    final(o) = new zcl_l4a_fixed_config_fty( value #( ) ).

    final(c) = new zcl_l4a_config( zif_l4a_config=>level-debug ).

    o->_config = c.

    "act

    "assert
    cl_abap_unit_assert=>assert_equals( exp = c
                                        act = o->zif_l4a_config_fty~config( value #( ) ) ).

  endmethod.

endclass.
