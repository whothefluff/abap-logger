*"* use this source file for your ABAP unit test classes
class _vars_reader_stub definition ##CLASS_FINAL
                        inheriting from zcl_msg_vars_reader
                        create public
                        for testing.

  public section.

    data vars type symsg.

    data last_msg type ref to if_abap_behv_message.

    methods read_behv redefinition.

endclass.
class _vars_reader_stub implementation.

  method read_behv.

    last_msg = i_msg.

    return vars.

  endmethod.

endclass.

class _ definition deferred.

class zcl_l4a_bal_appender definition local friends _.

class _ definition
        final
        for testing
        risk level harmless
        duration short.

  protected section ##SECTION_OK.

    methods get_level_type
              returning
                value(r_val) type ref to cl_abap_enumdescr.

    data _levels_backup type zcl_l4a_bal_appender=>t_level_map.

    data _msg_vars_reader_backup type ref to zcl_msg_vars_reader.

  private section.

    methods setup.

    methods teardown.

    methods all_levels_registered for testing.

    methods class_constr_sets_reader for testing.

    methods constr_sets_attr for testing.

    methods events_rets_attr for testing.

    methods name_rets_attr for testing.

    methods append_calls_xco_o for testing.

    methods append_reads_event_message for testing.

    methods append_adds_event_to_attr for testing.

endclass.
class _ implementation.

  method setup.

    _levels_backup = zcl_l4a_bal_appender=>_levels.

    _msg_vars_reader_backup = zcl_l4a_bal_appender=>_msg_vars_reader.

  endmethod.
  method teardown.

    zcl_l4a_bal_appender=>_levels = _levels_backup.

    zcl_l4a_bal_appender=>_msg_vars_reader = _msg_vars_reader_backup.

  endmethod.
  method get_level_type.

    final(o_type) = cast cl_abap_classdescr( cl_abap_typedescr=>describe_by_object_ref( new zcl_l4a_bal_appender( i_name = value #( )
                                                                                                                  i_xco = value #( ) ) ) ).

    final(lvl_type) = cast cl_abap_structdescr( o_type->get_attribute_type( '_LEVEL' ) ).

    final(lvl_components) = lvl_type->get_components( ).

    return cast #( lvl_components[ 1 ]-type ).

  endmethod.
  method all_levels_registered.

    "arrange
    final(lvl_ty) = get_level_type( ).

    final(raw_lvl_enum_vals) = value string_hashed_table( for <e> in lvl_ty->members where ( name ne 'ALL' )
                                                          ( <e>-value ) ).

    "act
    final(o) = new zcl_l4a_bal_appender( i_name = value #( )
                                         i_xco = value #( ) ).

    "assert
    final(mapped_lvl_vals) = value string_hashed_table( for <o> in o->_levels
                                                        ( conv #( lvl_ty->members[ name = exact #( <o>-enum ) ]-value ) ) ).

    cl_abap_unit_assert=>assert_true( act = xsdbool( lines( raw_lvl_enum_vals ) eq lines( filter #( raw_lvl_enum_vals in mapped_lvl_vals where table_line eq table_line ) ) )
                                      msg = `All enums should have a registered XCO level instance` ).

  endmethod.
  method class_constr_sets_reader.

    "act
    final(o) = new zcl_l4a_bal_appender( i_name = value #( )
                                         i_xco = value #( ) ).

    "assert
    cl_abap_unit_assert=>assert_bound( o->_msg_vars_reader ).

  endmethod.
  method constr_sets_attr.

    "arrange
    final(n) = `asdf`.

    final(x) = cast if_xco_cp_bal_log( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG' ) ).

    "act
    final(o) = new zcl_l4a_bal_appender( i_name = n
                                         i_xco = x ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( n eq o->_name
                                               and x eq o->_xco ) ).

  endmethod.
  method events_rets_attr.

    "arrange
    final(e) = value zif_l4a_appender=>t_events( ( new #( i_logger_handle = conv #( xco_cp=>uuid( )->as( xco_cp_uuid=>format->c22 )->value )
                                                          i_level = value #( )
                                                          i_message = value #( )
                                                          i_instant = value #( )
                                                          i_source = value #( ) ) ) ).

    final(o) = new zcl_l4a_bal_appender( i_name = value #( )
                                         i_xco = value #( ) ).

    o->_events = e.

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = e
                                        act = o->zif_l4a_appender~events( ) ).

  endmethod.
  method name_rets_attr.

    "arrange
    final(n) = `asdf`.

    final(o) = new zcl_l4a_bal_appender( i_name = value #( )
                                         i_xco = value #( ) ).

    o->_name = n.

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = n
                                        act = o->zif_l4a_appender~name( ) ).

  endmethod.
  method append_calls_xco_o.

    "arrange
    final(o) = new zcl_l4a_bal_appender( i_name = value #( )
                                         i_xco = value #( ) ).

    final(lvl) = value zcl_l4a_bal_appender=>t_level_map_entry( enum = value #( )
                                                                xco = xco_cp_bal=>level_of_detail->nine ).

    o->_levels = value #( ( lvl ) ).

    final(x) = cast if_xco_cp_bal_log( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG' ) ).

    o->_xco = x.

    final(reader) = new _vars_reader_stub( value #( ) ).

    reader->vars = value #( msgty = 'W'
                            msgid = 'ZMSG'
                            msgno = 001
                            msgv1 = 'random text' ).

    o->_msg_vars_reader = reader.

    cl_abap_testdouble=>configure_call( x )->and_expect( )->is_called_once( ).

    x->add_message( is_symsg = reader->vars
                    io_level_of_detail = lvl-xco ).

    "act
    o->zif_l4a_appender~append( new #( i_logger_handle = value #( )
                                       i_level = value #( )
                                       i_message = value #( )
                                       i_instant = value #( )
                                       i_source = value #( ) ) ).

    "assert
    cl_abap_testdouble=>verify_expectations( x ).

  endmethod.
  method append_reads_event_message.

    "arrange
    final(o) = new zcl_l4a_bal_appender( i_name = value #( )
                                         i_xco = cast #( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG' ) ) ).

    o->_levels = value #( ( enum = value #( )
                            xco = xco_cp_bal=>level_of_detail->nine ) ).

    final(reader) = new _vars_reader_stub( value #( ) ).

    o->_msg_vars_reader = reader.

    final(m) = cast if_abap_behv_message( cl_abap_testdouble=>create( 'IF_ABAP_BEHV_MESSAGE' ) ).

    "act
    o->zif_l4a_appender~append( new #( i_logger_handle = value #( )
                                       i_level = value #( )
                                       i_message = m
                                       i_instant = value #( )
                                       i_source = value #( ) ) ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = m
                                        act = reader->last_msg ).

  endmethod.
  method append_adds_event_to_attr.

    "arrange
    final(o) = new zcl_l4a_bal_appender( i_name = value #( )
                                         i_xco = value #( ) ).

    final(lvl) = value zcl_l4a_bal_appender=>t_level_map_entry( enum = value #( )
                                                                xco = xco_cp_bal=>level_of_detail->nine ).

    o->_levels = value #( ( lvl ) ).

    final(x) = cast if_xco_cp_bal_log( cl_abap_testdouble=>create( 'IF_XCO_CP_BAL_LOG' ) ).

    o->_xco = x.

    o->_msg_vars_reader = new _vars_reader_stub( value #( ) ).

    final(e) = new zcl_l4a_log_event( i_logger_handle = conv #( xco_cp=>uuid( )->value )
                                      i_level = lvl-enum
                                      i_message = cast #( cl_abap_testdouble=>create( 'IF_ABAP_BEHV_MESSAGE' ) )
                                      i_instant = utclong_current( )
                                      i_source = value #( ) ).

    "act
    o->zif_l4a_appender~append( e ).

    "assert
    cl_abap_unit_assert=>assert_table_contains( table = o->_events
                                                line = e ).

  endmethod.

endclass.
