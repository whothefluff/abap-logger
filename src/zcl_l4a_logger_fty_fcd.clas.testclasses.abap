*"* use this source file for your ABAP unit test classes
class _ definition deferred.

class zcl_l4a_logger_fty_fcd definition local friends _.

class _ definition
        final
        for testing
        risk level harmless
        duration short.

  private section.

    methods static_attrs_not_null for testing.

    methods fty_fty_is_instantiated for testing.

    methods builder_rets_new_o for testing.

endclass.
class _ implementation.

  method static_attrs_not_null.

    "act
    final(o) = new zcl_l4a_logger_fty_fcd( ).

    final(type) = cast cl_abap_classdescr( cl_abap_typedescr=>describe_by_object_ref( o ) ).

    "assert
    loop at type->attributes reference into final(attr) where is_class eq abap_true
                                                              and is_read_only eq abap_true
                                                              and type_kind eq cl_abap_typedescr=>typekind_oref.

      cl_abap_unit_assert=>assert_bound( act = o->(attr->*-name)
                                         quit = if_abap_unit_constant=>quit-no
                                         msg = `All visible static object references should be instantiated` ).

    endloop.

  endmethod.
  method fty_fty_is_instantiated.

    final(o) = new zcl_l4a_logger_fty_fcd( ).

    "assert
    cl_abap_unit_assert=>assert_bound( o->_factory_factory ).

  endmethod.
  method builder_rets_new_o.

    "act & assert
    cl_abap_unit_assert=>assert_true( xsdbool( zcl_l4a_logger_fty_fcd=>builder( ) ne zcl_l4a_logger_fty_fcd=>builder( ) ) ).

  endmethod.

endclass.
