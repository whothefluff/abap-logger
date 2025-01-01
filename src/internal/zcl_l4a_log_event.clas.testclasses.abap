*"* use this source file for your ABAP unit test classes
class _ definition deferred.

class zcl_l4a_log_event definition local friends _.

class _ definition
        final
        for testing
        risk level harmless
        duration short.

  private section.

    methods constructor_sets_attr for testing.

    methods instant_rets_attr for testing.

    methods level_rets_attr for testing.

    methods logger_handle_rets_attr for testing.

    methods message_rets_attr for testing.

    methods source_rets_attr for testing.

endclass.
class _ implementation.

  method constructor_sets_attr.

    "arrange
    final(h) = conv zif_l4a_logger=>t_handle( xco_cp=>uuid( )->value ).

    final(l) = zif_l4a_config=>level-info.

    final(m) = cast if_abap_behv_message( cl_abap_testdouble=>create( 'IF_ABAP_BEHV_MESSAGE' ) ).

    final(i) = utclong_current( ).

    final(s) = cast if_xco_cp_call_stack( cl_abap_testdouble=>create( 'IF_XCO_CP_CALL_STACK' ) ).

    "act
    final(o) = new zcl_l4a_log_event( i_logger_handle = h
                                      i_level = l
                                      i_message = m
                                      i_instant = i
                                      i_source = s ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( o->_logger_handle eq h
                                               and o->_level eq l
                                               and o->_message eq m
                                               and o->_instant eq i
                                               and o->_source eq s ) ).

  endmethod.
  method instant_rets_attr.

    "arrange
    final(o) = new zcl_l4a_log_event( i_logger_handle = value #( )
                                      i_level = value #( )
                                      i_message = value #( )
                                      i_instant = value #( )
                                      i_source = value #( ) ).

    final(i) = utclong_current( ).

    o->_instant = i.

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = i
                                        act = o->instant( ) ).

  endmethod.
  method level_rets_attr.

    "arrange
    final(o) = new zcl_l4a_log_event( i_logger_handle = value #( )
                                      i_level = value #( )
                                      i_message = value #( )
                                      i_instant = value #( )
                                      i_source = value #( ) ).

    final(l) = zif_l4a_config=>level-info.

    o->_level = l.

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = l
                                        act = o->level( ) ).

  endmethod.
  method logger_handle_rets_attr.

    "arrange
    final(o) = new zcl_l4a_log_event( i_logger_handle = value #( )
                                      i_level = value #( )
                                      i_message = value #( )
                                      i_instant = value #( )
                                      i_source = value #( ) ).

    final(h) = conv zif_l4a_logger=>t_handle( xco_cp=>uuid( )->value ).

    o->_logger_handle = h.

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = h
                                        act = o->logger_handle( ) ).

  endmethod.
  method message_rets_attr.

    "arrange
    final(o) = new zcl_l4a_log_event( i_logger_handle = value #( )
                                      i_level = value #( )
                                      i_message = value #( )
                                      i_instant = value #( )
                                      i_source = value #( ) ).

    final(m) = cast if_abap_behv_message( cl_abap_testdouble=>create( 'IF_ABAP_BEHV_MESSAGE' ) ).

    o->_message = m.

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = m
                                        act = o->message( ) ).

  endmethod.
  method source_rets_attr.

    "arrange
    final(o) = new zcl_l4a_log_event( i_logger_handle = value #( )
                                      i_level = value #( )
                                      i_message = value #( )
                                      i_instant = value #( )
                                      i_source = value #( ) ).

    final(s) = cast if_xco_cp_call_stack( cl_abap_testdouble=>create( 'IF_XCO_CP_CALL_STACK' ) ).

    o->_source = s.

    "act & assert
    cl_abap_unit_assert=>assert_equals( exp = s
                                        act = o->source( ) ).

  endmethod.

endclass.
