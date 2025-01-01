*"* use this source file for your ABAP unit test classes
class _ definition
        final
        for testing
        risk level harmless
        duration short.

  private section.

    methods static_attr_not_null for testing.

endclass.
class _ implementation.

  method static_attr_not_null.

    "act
    final(o) = new zcl_l4a_service_providers( ).

    final(type) = cast cl_abap_classdescr( cl_abap_typedescr=>describe_by_object_ref( o ) ).

    "assert
    loop at type->attributes reference into final(attr) where is_class eq abap_true
                                                              and is_read_only eq abap_true
                                                              and type_kind eq cl_abap_typedescr=>typekind_oref.

      cl_abap_unit_assert=>assert_bound( act = o->(attr->*-name)
                                         quit = if_abap_unit_constant=>quit-no
                                         msg = `All static object references should be instantiated` ).

    endloop.

  endmethod.

endclass.
