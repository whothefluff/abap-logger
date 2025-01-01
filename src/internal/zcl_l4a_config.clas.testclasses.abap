*"* use this source file for your ABAP unit test classes
class _ definition deferred.

class zcl_l4a_config definition local friends _.

class _ definition
        final
        for testing
        risk level harmless
        duration short.

  private section.

    methods constructor_sets_attr for testing.

    methods current_level_rets_attr for testing.

endclass.
class _ implementation.

  method constructor_sets_attr.

    "arrange
    final(l) = zif_l4a_config=>level-info.

    "act
    final(o) = new zcl_l4a_config( i_level = l ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = l
                                        act = o->_level ).

  endmethod.
  method current_level_rets_attr.

    "arrange
    final(c) = new zcl_l4a_config( i_level = value #( ) ).

    final(l) = zif_l4a_config=>level-info.

    c->_level = l.

    "act
    final(o) = cast zif_l4a_config( new zcl_l4a_config( i_level = l ) ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = l
                                        act = o->current_level( ) ).

  endmethod.

endclass.
