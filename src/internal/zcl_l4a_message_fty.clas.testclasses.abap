*"* use this source file for your ABAP unit test classes
class _ definition deferred.

class zcl_l4a_message_fty definition local friends _.

class _message_fty_stub definition ##CLASS_FINAL
                        inheriting from zcl_message_fty
                        create public
                        for testing.

  public section.

    data result type ref to zcl_message.

    data last_free_text type string.

    data last_type type ref to zif_message_type.

    data last_variables type zcl_message=>t_variables.

    data last_xco type ref to if_xco_message.

    methods from_system_message redefinition.

    methods from_variables redefinition.

    methods from_string redefinition.

    methods clone_xco redefinition.

endclass.
class _message_fty_stub implementation.

  method from_system_message.

    return result.

  endmethod.
  method from_variables.

    last_variables = i_variables.

    return result.

  endmethod.
  method from_string.

    last_free_text = i_free_text.

    last_type = i_type.

    return result.

  endmethod.
  method clone_xco.

    last_xco = i_message.

    return result.

  endmethod.

endclass.

class _vars_reader_stub definition ##CLASS_FINAL
                        inheriting from zcl_msg_vars_reader
                        create public
                        for testing.

  public section.

    data result type symsg.

    data last_method type string.

    data last_msg type ref to object.

    methods read_basic redefinition.

    methods read_t100 redefinition.

    methods read_t100_dyn redefinition.

    methods read_behv redefinition.

endclass.
class _vars_reader_stub implementation.

  method read_basic.

    last_method = `READ_BASIC`.

    last_msg = i_msg.

    return result.

  endmethod.
  method read_t100.

    last_method = `READ_T100`.

    last_msg = i_msg.

    return result.

  endmethod.
  method read_t100_dyn.

    last_method = `READ_T100_DYN`.

    last_msg = i_msg.

    return result.

  endmethod.
  method read_behv.

    last_method = `READ_BEHV`.

    last_msg = i_msg.

    return result.

  endmethod.

endclass.

class _type_fty_stub definition ##CLASS_FINAL
                     inheriting from zcl_message_type_fty
                     create public
                     for testing.

  public section.

    data result type ref to zif_message_type.

    data last_old type sy-msgty.

    methods from_old redefinition.

endclass.
class _type_fty_stub implementation.

  method from_old.

    last_old = i_old.

    return result.

  endmethod.

endclass.

class _type_severities_stub definition ##CLASS_FINAL
                            inheriting from zcl_msg_type_severity_pairs
                            create public
                            for testing.

  public section.

    data result type symsgty.

    data last_type type symsgty.

    methods clean_type redefinition.

endclass.
class _type_severities_stub implementation.

  method clean_type.

    last_type = i_type.

    return result.

  endmethod.

endclass.

class _no_stack_spy definition ##CLASS_FINAL
                    create public
                    for testing.

  public section.

    interfaces zif_l4a_message_fty.

    types: begin of t_call,
             free_text type string,
             type type symsgty,
           end of t_call,
           t_calls type standard table of _no_stack_spy=>t_call with empty key.

    types t_xco_msgs type standard table of ref to if_xco_message with empty key.

    data result type zif_l4a_logger=>t_messages.

    data charlike_calls type _no_stack_spy=>t_calls.

    data last_msg type ref to if_message.

    data last_type type symsgty.

    data xco_msgs type _no_stack_spy=>t_xco_msgs.

endclass.
class _no_stack_spy implementation.

  method zif_l4a_message_fty~from_charlike.

    charlike_calls = value #( base charlike_calls
                              ( free_text = i_free_text
                                type = i_type ) ).

    return result.

  endmethod.
  method zif_l4a_message_fty~from_msg.

    last_msg = i_msg.

    last_type = i_type.

    return result.

  endmethod.
  method zif_l4a_message_fty~from_xco_msg.

    xco_msgs = value #( base xco_msgs
                        ( i_msg ) ).

    return result.

  endmethod.

endclass.

"! Answers with its attributes for the methods listed in {@link .DATA:STUBBED}, and as the real class otherwise
class _fty_spy definition ##CLASS_FINAL
               inheriting from zcl_l4a_message_fty
               create public
               for testing
               friends _.

  public section.

    types t_types type standard table of symsgty with empty key.

    types t_raw_msgs type standard table of symsg with empty key.

    types: begin of t_charlike_call,
             free_text type string,
             type type symsgty,
           end of t_charlike_call,
           t_charlike_calls type standard table of _fty_spy=>t_charlike_call with empty key.

    types: begin of t_cause_call,
             prev_exc type ref to cx_root,
             type type symsgty,
             class_display type zif_l4a_message_fty=>t_class_display,
             nesting_level type i,
           end of t_cause_call,
           t_cause_calls type standard table of _fty_spy=>t_cause_call with empty key.

    types: begin of t_exc_call,
             class_display type zif_l4a_message_fty=>t_class_display,
             exc type ref to cx_root,
             type type symsgty,
             cause_msgs type zif_l4a_logger=>t_messages,
           end of t_exc_call,
           t_exc_calls type standard table of _fty_spy=>t_exc_call with empty key.

    data stubbed type string_hashed_table.

    data stack type zif_l4a_logger=>t_messages.

    data stack_types type _fty_spy=>t_types.

    data type_result type ref to zif_message_type.

    data type_of_types type _fty_spy=>t_types.

    data caller_text type string.

    data raw_result type zif_l4a_logger=>t_messages.

    data raw_msgs type _fty_spy=>t_raw_msgs.

    data charlike_result type zif_l4a_logger=>t_messages.

    data charlike_calls type _fty_spy=>t_charlike_calls.

    data msg_result type zif_l4a_logger=>t_messages.

    data last_msg type ref to if_message.

    data last_msg_type type symsgty.

    data news_result type zif_l4a_logger=>t_messages.

    data last_news type ref to if_xco_news.

    data cause_result type zif_l4a_logger=>t_messages.

    data cause_calls type _fty_spy=>t_cause_calls.

    data exc_result type zif_l4a_logger=>t_messages.

    data exc_calls type _fty_spy=>t_exc_calls.

    methods zif_l4a_message_fty~from_raw_msg redefinition.

    methods zif_l4a_message_fty~from_charlike redefinition.

    methods zif_l4a_message_fty~from_msg redefinition.

    methods zif_l4a_message_fty~from_xco_news redefinition.

  protected section.

    methods caller redefinition.

    methods stack_as_preceding_line redefinition.

    methods type_of redefinition.

    methods assemble_exc_messages redefinition.

    methods assemble_cause_exc_messages redefinition.

endclass.
class _fty_spy implementation.

  method zif_l4a_message_fty~from_raw_msg.

    if line_exists( stubbed[ table_line = `FROM_RAW_MSG` ] ).

      raw_msgs = value #( base raw_msgs
                          ( i_msg ) ).

      return raw_result.

    endif.

    return super->zif_l4a_message_fty~from_raw_msg( i_msg ).

  endmethod.
  method zif_l4a_message_fty~from_charlike.

    if line_exists( stubbed[ table_line = `FROM_CHARLIKE` ] ).

      charlike_calls = value #( base charlike_calls
                                ( free_text = i_free_text
                                  type = i_type ) ).

      return charlike_result.

    endif.

    return super->zif_l4a_message_fty~from_charlike( i_free_text = i_free_text
                                                     i_replacements = i_replacements
                                                     i_type = i_type ).

  endmethod.
  method zif_l4a_message_fty~from_msg.

    if line_exists( stubbed[ table_line = `FROM_MSG` ] ).

      last_msg = i_msg.

      last_msg_type = i_type.

      return msg_result.

    endif.

    return super->zif_l4a_message_fty~from_msg( i_msg = i_msg
                                                i_type = i_type ).

  endmethod.
  method zif_l4a_message_fty~from_xco_news.

    if line_exists( stubbed[ table_line = `FROM_XCO_NEWS` ] ).

      last_news = i_news.

      return news_result.

    endif.

    return super->zif_l4a_message_fty~from_xco_news( i_news ).

  endmethod.
  method caller.

    if line_exists( stubbed[ table_line = `CALLER` ] ).

      return caller_text.

    endif.

    return super->caller( ).

  endmethod.
  method stack_as_preceding_line.

    if line_exists( stubbed[ table_line = `STACK_AS_PRECEDING_LINE` ] ).

      stack_types = value #( base stack_types
                             ( i_type ) ).

      return stack.

    endif.

    return super->stack_as_preceding_line( i_type ).

  endmethod.
  method type_of.

    if line_exists( stubbed[ table_line = `TYPE_OF` ] ).

      type_of_types = value #( base type_of_types
                               ( i_type ) ).

      return type_result.

    endif.

    return super->type_of( i_type ).

  endmethod.
  method assemble_exc_messages.

    if line_exists( stubbed[ table_line = `ASSEMBLE_EXC_MESSAGES` ] ).

      exc_calls = value #( base exc_calls
                           ( class_display = i_class_display
                             exc = i_exc
                             type = i_type
                             cause_msgs = i_cause_msgs ) ).

      return exc_result.

    endif.

    return super->assemble_exc_messages( i_class_display = i_class_display
                                         i_exc = i_exc
                                         i_type = i_type
                                         i_cause_msgs = i_cause_msgs ).

  endmethod.
  method assemble_cause_exc_messages.

    if line_exists( stubbed[ table_line = `ASSEMBLE_CAUSE_EXC_MESSAGES` ] ).

      cause_calls = value #( base cause_calls
                             ( prev_exc = i_prev_exc
                               type = i_type
                               class_display = i_class_display
                               nesting_level = i_nesting_level ) ).

      return cause_result.

    endif.

    return super->assemble_cause_exc_messages( i_prev_exc = i_prev_exc
                                               i_type = i_type
                                               i_class_display = i_class_display
                                               i_nesting_level = i_nesting_level ).

  endmethod.

endclass.

class _exc definition ##CLASS_FINAL
           inheriting from cx_no_check
           create public.

  public section.

    data text type string.

    methods constructor
              importing
                i_text type string optional
                i_previous type ref to cx_root optional
                preferred parameter i_text.

    methods if_message~get_text redefinition.

endclass.
class _exc implementation.

  method constructor.

    super->constructor( previous = i_previous ).

    text = i_text.

  endmethod.
  method if_message~get_text.

    return text.

  endmethod.

endclass.

class _ definition
        final
        for testing
        risk level harmless
        duration short.

  protected section ##SECTION_OK.

    types: begin of t_bapiret,
             type type symsgty,
             id type symsgid,
             number type symsgno,
             message type string,
             message_v1 type symsgv,
             message_v2 type symsgv,
             message_v3 type symsgv,
             message_v4 type symsgv,
           end of t_bapiret,
           t_bapirets type standard table of _=>t_bapiret with empty key.

    data _no_stack_backup type ref to zif_l4a_message_fty.

    data _message_fty_backup type ref to zcl_message_fty.

    data _type_fty_backup type ref to zcl_message_type_fty.

    data _type_severities_backup type ref to zcl_msg_type_severity_pairs.

    data _msg_vars_reader_backup type ref to zcl_msg_vars_reader.

    methods marker
              returning
                value(r_val) type ref to zcl_message.

  private section.

    methods setup.

    methods teardown.

    methods class_constr_sets_attr for testing.

    methods constr_sets_attr for testing.

    methods bapiret_struct_calls_raw_msg for testing.

    methods bapiret_table_calls_raw_msg for testing.

    methods bapiret_untyped_uses_fallback for testing.

    methods bapiret_text_calls_charlike for testing.

    methods bapiret_empty_throws for testing.

    methods bapiret_old_struct_uses_text for testing.

    methods bapiret_partial_uses_text for testing.

    methods charlike_replaces_placeholders for testing.

    methods charlike_skips_empty_keys for testing.

    methods charlike_passes_cleaned_type for testing.

    methods charlike_rets_stack_then_msg for testing.

    methods sy_rets_stack_then_sys_msg for testing.

    methods exception_none_skips_causes for testing.

    methods exception_one_level_one_cause for testing.

    methods exception_all_lvls_all_causes for testing.

    methods exception_rets_assembled_msgs for testing.

    methods raw_msg_rets_stack_then_msg for testing.

    methods msg_reads_basic_vars for testing.

    methods msg_typed_keeps_type for testing.

    methods msg_untyped_uses_given_type for testing.

    methods t100_msg_reads_t100_vars for testing.

    methods t100_msg_typed_keeps_type for testing.

    methods t100_msg_untyped_uses_type for testing.

    methods t100_dyn_msg_reads_dyn_vars for testing.

    methods t100_dyn_msg_typed_keeps_type for testing.

    methods t100_dyn_untyped_falls_back for testing.

    methods behv_msg_reads_behv_vars for testing.

    methods behv_msg_typed_keeps_type for testing.

    methods behv_msg_untyped_falls_back for testing.

    methods xco_msg_rets_stack_then_clone for testing.

    methods xco_news_rets_stack_then_msgs for testing.

    methods xco_text_passes_lines_to_news for testing.

    methods caller_rets_calling_line for testing.

    methods stack_off_rets_nothing for testing.

    methods stack_on_rets_caller_msg for testing.

    methods type_of_cleans_then_converts for testing.

    methods cause_absolute_lists_class for testing.

    methods cause_relative_lists_class for testing.

    methods cause_none_skips_class for testing.

    methods cause_no_text_lists_class for testing.

    methods cause_nesting_indents for testing.

    methods exc_absolute_lists_class for testing.

    methods exc_relative_lists_class for testing.

    methods exc_none_uses_stacked_msg for testing.

    methods exc_appends_causes for testing.

endclass.
class _ implementation.

  method setup.

    _no_stack_backup = zcl_l4a_message_fty=>_no_stack.

    _message_fty_backup = zcl_l4a_message_fty=>_message_fty.

    _type_fty_backup = zcl_l4a_message_fty=>_type_fty.

    _type_severities_backup = zcl_l4a_message_fty=>_type_severities.

    _msg_vars_reader_backup = zcl_l4a_message_fty=>_msg_vars_reader.

  endmethod.
  method teardown.

    zcl_l4a_message_fty=>_no_stack = _no_stack_backup.

    zcl_l4a_message_fty=>_message_fty = _message_fty_backup.

    zcl_l4a_message_fty=>_type_fty = _type_fty_backup.

    zcl_l4a_message_fty=>_type_severities = _type_severities_backup.

    zcl_l4a_message_fty=>_msg_vars_reader = _msg_vars_reader_backup.

  endmethod.
  method marker.

    return new zcl_message( i_id = 'ZMSG'
                            i_number = 001 ).

  endmethod.
  method class_constr_sets_attr.

    "act
    final(o) = new zcl_l4a_message_fty( ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( o->_no_stack is bound
                                               and o->_message_fty is bound
                                               and o->_type_fty is bound
                                               and o->_type_severities is bound
                                               and o->_msg_vars_reader is bound ) ).

  endmethod.
  method constr_sets_attr.

    "act
    final(o) = new zcl_l4a_message_fty( zcl_l4a_message_fty=>adding_stack_data-as_preceding_line ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = zcl_l4a_message_fty=>adding_stack_data-as_preceding_line
                                        act = o->_adding_stack_data ).

  endmethod.
  method bapiret_struct_calls_raw_msg.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` )
                            ( `FROM_CHARLIKE` ) ).

    spy->raw_result = value #( ( marker( ) ) ).

    "act
    final(msgs) = spy->from_bapiret( value t_bapiret( type = 'W'
                                                      id = 'ZMSG'
                                                      number = 001
                                                      message = `ignored`
                                                      message_v1 = '1'
                                                      message_v2 = '2'
                                                      message_v3 = '3'
                                                      message_v4 = '4' ) ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( spy->raw_msgs eq value _fty_spy=>t_raw_msgs( ( msgty = 'W'
                                                                                              msgid = 'ZMSG'
                                                                                              msgno = 001
                                                                                              msgv1 = '1'
                                                                                              msgv2 = '2'
                                                                                              msgv3 = '3'
                                                                                              msgv4 = '4' ) )
                                               and spy->charlike_calls is initial
                                               and msgs eq spy->raw_result ) ).

  endmethod.
  method bapiret_table_calls_raw_msg.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` )
                            ( `FROM_CHARLIKE` ) ).

    spy->raw_result = value #( ( marker( ) ) ).

    "act
    final(msgs) = spy->from_bapiret( value t_bapirets( ( type = 'W'
                                                         id = 'ZMSG'
                                                         number = 001 )
                                                       ( type = 'E'
                                                         id = 'ZMSG'
                                                         number = 002 ) ) ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( spy->raw_msgs eq value _fty_spy=>t_raw_msgs( ( msgty = 'W'
                                                                                              msgid = 'ZMSG'
                                                                                              msgno = 001 )
                                                                                            ( msgty = 'E'
                                                                                              msgid = 'ZMSG'
                                                                                              msgno = 002 ) )
                                               and msgs eq value zif_l4a_logger=>t_messages( ( spy->raw_result[ 1 ] )
                                                                                             ( spy->raw_result[ 1 ] ) ) ) ).

  endmethod.
  method bapiret_untyped_uses_fallback.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` )
                            ( `FROM_CHARLIKE` ) ).

    "act
    spy->from_bapiret( i_bapi_return = value t_bapiret( id = 'ZMSG'
                                                        number = 001 )
                       i_fallback_type = 'S' ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _fty_spy=>t_raw_msgs( ( msgty = 'S'
                                                                            msgid = 'ZMSG'
                                                                            msgno = 001 ) )
                                        act = spy->raw_msgs ).

  endmethod.
  method bapiret_text_calls_charlike.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` )
                            ( `FROM_CHARLIKE` ) ).

    spy->charlike_result = value #( ( marker( ) ) ).

    "act
    final(msgs) = spy->from_bapiret( value t_bapiret( type = 'E'
                                                      message = `free text` ) ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( spy->charlike_calls eq value _fty_spy=>t_charlike_calls( ( free_text = `free text`
                                                                                                          type = 'E' ) )
                                               and spy->raw_msgs is initial
                                               and msgs eq spy->charlike_result ) ).

  endmethod.
  method bapiret_empty_throws.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` )
                            ( `FROM_CHARLIKE` ) ).

    "act
    try.

      spy->from_bapiret( value t_bapiret( type = 'E' ) ).

    catch cx_parameter_invalid into final(e).

    endtry.

    "assert
    cl_abap_unit_assert=>assert_equals( exp = `I_BAPI_RETURN`
                                        act = e->parameter ).

  endmethod.
  method bapiret_old_struct_uses_text.

    types: begin of bapireturn,
             type type symsgty,
             code type c length 5,
             message type string,
             message_v1 type symsgv,
             message_v2 type symsgv,
             message_v3 type symsgv,
             message_v4 type symsgv,
           end of bapireturn.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` )
                            ( `FROM_CHARLIKE` ) ).

    "act
    spy->from_bapiret( value bapireturn( type = 'W'
                                         code = 'XY001'
                                         message = `old text`
                                         message_v1 = '1' ) ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( spy->charlike_calls eq value _fty_spy=>t_charlike_calls( ( free_text = `old text`
                                                                                                          type = 'W' ) )
                                               and spy->raw_msgs is initial ) ).

  endmethod.
  method bapiret_partial_uses_text.

    "each one lacks exactly one of the components a message class message needs
    types: begin of no_id,
             type type symsgty,
             number type symsgno,
             message type string,
             message_v1 type symsgv,
             message_v2 type symsgv,
             message_v3 type symsgv,
             message_v4 type symsgv,
           end of no_id,
           begin of no_number,
             type type symsgty,
             id type symsgid,
             message type string,
             message_v1 type symsgv,
             message_v2 type symsgv,
             message_v3 type symsgv,
             message_v4 type symsgv,
           end of no_number,
           begin of no_v1,
             type type symsgty,
             id type symsgid,
             number type symsgno,
             message type string,
             message_v2 type symsgv,
             message_v3 type symsgv,
             message_v4 type symsgv,
           end of no_v1,
           begin of no_v2,
             type type symsgty,
             id type symsgid,
             number type symsgno,
             message type string,
             message_v1 type symsgv,
             message_v3 type symsgv,
             message_v4 type symsgv,
           end of no_v2,
           begin of no_v3,
             type type symsgty,
             id type symsgid,
             number type symsgno,
             message type string,
             message_v1 type symsgv,
             message_v2 type symsgv,
             message_v4 type symsgv,
           end of no_v3,
           begin of no_v4,
             type type symsgty,
             id type symsgid,
             number type symsgno,
             message type string,
             message_v1 type symsgv,
             message_v2 type symsgv,
             message_v3 type symsgv,
           end of no_v4.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` )
                            ( `FROM_CHARLIKE` ) ).

    "act
    spy->from_bapiret( value no_id( type = 'W'
                                    message = `no id` ) ).

    spy->from_bapiret( value no_number( type = 'W'
                                        id = 'ZX'
                                        message = `no number` ) ).

    spy->from_bapiret( value no_v1( type = 'W'
                                    id = 'ZX'
                                    message = `no v1` ) ).

    spy->from_bapiret( value no_v2( type = 'W'
                                    id = 'ZX'
                                    message = `no v2` ) ).

    spy->from_bapiret( value no_v3( type = 'W'
                                    id = 'ZX'
                                    message = `no v3` ) ).

    spy->from_bapiret( value no_v4( type = 'W'
                                    id = 'ZX'
                                    message = `no v4` ) ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( spy->charlike_calls eq value _fty_spy=>t_charlike_calls( ( free_text = `no id`
                                                                                                          type = 'W' )
                                                                                                        ( free_text = `no number`
                                                                                                          type = 'W' )
                                                                                                        ( free_text = `no v1`
                                                                                                          type = 'W' )
                                                                                                        ( free_text = `no v2`
                                                                                                          type = 'W' )
                                                                                                        ( free_text = `no v3`
                                                                                                          type = 'W' )
                                                                                                        ( free_text = `no v4`
                                                                                                          type = 'W' ) )
                                               and spy->raw_msgs is initial ) ).

  endmethod.
  method charlike_replaces_placeholders.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `STACK_AS_PRECEDING_LINE` )
                            ( `TYPE_OF` ) ).

    final(message_fty) = new _message_fty_stub( ).

    zcl_l4a_message_fty=>_message_fty = message_fty.

    "act
    spy->from_charlike( i_free_text = 'a &1 b &2'
                        i_replacements = value #( ( key = '&1'
                                                    val = `  x  ` )
                                                  ( key = '&2'
                                                    val = `y` ) )
                        i_type = 'I' ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = `a x b y`
                                        act = message_fty->last_free_text ).

  endmethod.
  method charlike_skips_empty_keys.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `STACK_AS_PRECEDING_LINE` )
                            ( `TYPE_OF` ) ).

    final(message_fty) = new _message_fty_stub( ).

    zcl_l4a_message_fty=>_message_fty = message_fty.

    "act
    spy->from_charlike( i_free_text = 'a b'
                        i_replacements = value #( ( key = ``
                                                    val = `x` ) )
                        i_type = 'I' ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = `a b`
                                        act = message_fty->last_free_text ).

  endmethod.
  method charlike_passes_cleaned_type.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `STACK_AS_PRECEDING_LINE` )
                            ( `TYPE_OF` ) ).

    spy->type_result = cast #( cl_abap_testdouble=>create( 'ZIF_MESSAGE_TYPE' ) ).

    final(message_fty) = new _message_fty_stub( ).

    zcl_l4a_message_fty=>_message_fty = message_fty.

    "act
    spy->from_charlike( i_free_text = 'a'
                        i_type = 'A' ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( message_fty->last_type eq spy->type_result
                                               and spy->type_of_types eq value _fty_spy=>t_types( ( 'A' ) ) ) ).

  endmethod.
  method charlike_rets_stack_then_msg.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `STACK_AS_PRECEDING_LINE` )
                            ( `TYPE_OF` ) ).

    spy->stack = value #( ( marker( ) ) ).

    final(message_fty) = new _message_fty_stub( ).

    message_fty->result = marker( ).

    zcl_l4a_message_fty=>_message_fty = message_fty.

    "act
    final(msgs) = spy->from_charlike( i_free_text = 'a'
                                      i_type = 'W' ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( msgs eq value zif_l4a_logger=>t_messages( ( spy->stack[ 1 ] )
                                                                                         ( message_fty->result ) )
                                               and spy->stack_types eq value _fty_spy=>t_types( ( 'W' ) ) ) ).

  endmethod.
  method sy_rets_stack_then_sys_msg.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `STACK_AS_PRECEDING_LINE` ) ).

    spy->stack = value #( ( marker( ) ) ).

    final(message_fty) = new _message_fty_stub( ).

    message_fty->result = marker( ).

    zcl_l4a_message_fty=>_message_fty = message_fty.

    "only sets SY-MSGTY: a variable ID isn't checked statically, and INTO just builds a text
    final(msgid) = conv symsgid( 'ZX' ).

    message id msgid type 'W' number '001' into final(dummy) ##NEEDED.

    "act
    final(msgs) = spy->from_sy( ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( msgs eq value zif_l4a_logger=>t_messages( ( spy->stack[ 1 ] )
                                                                                         ( message_fty->result ) )
                                               and spy->stack_types eq value _fty_spy=>t_types( ( 'W' ) ) ) ).

  endmethod.
  method exception_none_skips_causes.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `ASSEMBLE_CAUSE_EXC_MESSAGES` )
                            ( `ASSEMBLE_EXC_MESSAGES` ) ).

    final(exc) = new _exc( i_text = `exception`
                           i_previous = new _exc( `cause` ) ).

    "act
    spy->from_exception( i_exc = exc
                         i_levels = zcl_l4a_message_fty=>chaining_level-none ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( spy->cause_calls is initial
                                               and spy->exc_calls[ 1 ]-cause_msgs is initial ) ).

  endmethod.
  method exception_one_level_one_cause.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `ASSEMBLE_CAUSE_EXC_MESSAGES` )
                            ( `ASSEMBLE_EXC_MESSAGES` ) ).

    final(cause) = new _exc( i_text = `cause`
                             i_previous = new _exc( `cause of the cause` ) ).

    "act
    spy->from_exception( i_exc = new _exc( i_text = `exception`
                                           i_previous = cause )
                         i_type = 'W'
                         i_levels = zcl_l4a_message_fty=>chaining_level-one
                         i_class_display = zcl_l4a_message_fty=>class_display-relative_name ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _fty_spy=>t_cause_calls( ( prev_exc = cause
                                                                               type = 'W'
                                                                               class_display = zcl_l4a_message_fty=>class_display-relative_name
                                                                               nesting_level = 1 ) )
                                        act = spy->cause_calls ).

  endmethod.
  method exception_all_lvls_all_causes.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `ASSEMBLE_CAUSE_EXC_MESSAGES` )
                            ( `ASSEMBLE_EXC_MESSAGES` ) ).

    final(cause_of_cause) = new _exc( `cause of the cause` ).

    final(cause) = new _exc( i_text = `cause`
                             i_previous = cause_of_cause ).

    "act
    spy->from_exception( i_exc = new _exc( i_text = `exception`
                                           i_previous = cause )
                         i_type = 'W'
                         i_levels = zcl_l4a_message_fty=>chaining_level-all
                         i_class_display = zcl_l4a_message_fty=>class_display-none ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _fty_spy=>t_cause_calls( type = 'W'
                                                                             class_display = zcl_l4a_message_fty=>class_display-none
                                                                             ( prev_exc = cause
                                                                               nesting_level = 1 )
                                                                             ( prev_exc = cause_of_cause
                                                                               nesting_level = 2 ) )
                                        act = spy->cause_calls ).

  endmethod.
  method exception_rets_assembled_msgs.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `ASSEMBLE_CAUSE_EXC_MESSAGES` )
                            ( `ASSEMBLE_EXC_MESSAGES` ) ).

    spy->cause_result = value #( ( marker( ) ) ).

    spy->exc_result = value #( ( marker( ) ) ).

    final(exc) = new _exc( i_text = `exception`
                           i_previous = new _exc( i_text = `cause`
                                                  i_previous = new _exc( `cause of the cause` ) ) ).

    "act
    final(msgs) = spy->from_exception( i_exc = exc
                                       i_type = 'W'
                                       i_levels = zcl_l4a_message_fty=>chaining_level-two
                                       i_class_display = zcl_l4a_message_fty=>class_display-relative_name ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( spy->exc_calls eq value _fty_spy=>t_exc_calls( ( class_display = zcl_l4a_message_fty=>class_display-relative_name
                                                                                                exc = exc
                                                                                                type = 'W'
                                                                                                cause_msgs = value #( ( spy->cause_result[ 1 ] )
                                                                                                                      ( spy->cause_result[ 1 ] ) ) ) )
                                               and msgs eq spy->exc_result ) ).

  endmethod.
  method raw_msg_rets_stack_then_msg.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `STACK_AS_PRECEDING_LINE` ) ).

    spy->stack = value #( ( marker( ) ) ).

    final(message_fty) = new _message_fty_stub( ).

    message_fty->result = marker( ).

    zcl_l4a_message_fty=>_message_fty = message_fty.

    final(vars) = value symsg( msgty = 'W'
                               msgid = 'ZMSG'
                               msgno = 001
                               msgv1 = '1' ).

    "act
    final(msgs) = spy->from_raw_msg( vars ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( msgs eq value zif_l4a_logger=>t_messages( ( spy->stack[ 1 ] )
                                                                                         ( message_fty->result ) )
                                               and message_fty->last_variables eq vars
                                               and spy->stack_types eq value _fty_spy=>t_types( ( 'W' ) ) ) ).

  endmethod.
  method msg_reads_basic_vars.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` ) ).

    spy->raw_result = value #( ( marker( ) ) ).

    final(reader) = new _vars_reader_stub( value #( ) ).

    zcl_l4a_message_fty=>_msg_vars_reader = reader.

    final(msg) = marker( ).

    "act
    final(msgs) = spy->from_msg( i_msg = msg
                                 i_type = 'S' ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( reader->last_method eq `READ_BASIC`
                                               and reader->last_msg eq msg
                                               and msgs eq spy->raw_result ) ).

  endmethod.
  method msg_typed_keeps_type.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` ) ).

    final(reader) = new _vars_reader_stub( value #( ) ).

    reader->result = value #( msgty = 'W'
                              msgid = 'ZMSG'
                              msgno = 001
                              msgv1 = '1' ).

    zcl_l4a_message_fty=>_msg_vars_reader = reader.

    "act
    spy->from_msg( i_msg = marker( )
                   i_type = 'S' ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _fty_spy=>t_raw_msgs( ( reader->result ) )
                                        act = spy->raw_msgs ).

  endmethod.
  method msg_untyped_uses_given_type.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` ) ).

    final(reader) = new _vars_reader_stub( value #( ) ).

    reader->result = value #( msgid = 'ZMSG'
                              msgno = 001
                              msgv1 = '1' ).

    zcl_l4a_message_fty=>_msg_vars_reader = reader.

    "act
    spy->from_msg( i_msg = marker( )
                   i_type = 'S' ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _fty_spy=>t_raw_msgs( ( value #( base reader->result
                                                                                     msgty = 'S' ) ) )
                                        act = spy->raw_msgs ).

  endmethod.
  method t100_msg_reads_t100_vars.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` ) ).

    spy->raw_result = value #( ( marker( ) ) ).

    final(reader) = new _vars_reader_stub( value #( ) ).

    zcl_l4a_message_fty=>_msg_vars_reader = reader.

    final(msg) = marker( ).

    "act
    final(msgs) = spy->from_t100_msg( i_msg = msg
                                      i_type = 'S' ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( reader->last_method eq `READ_T100`
                                               and reader->last_msg eq msg
                                               and msgs eq spy->raw_result ) ).

  endmethod.
  method t100_msg_typed_keeps_type.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` ) ).

    final(reader) = new _vars_reader_stub( value #( ) ).

    reader->result = value #( msgty = 'W'
                              msgid = 'ZMSG'
                              msgno = 001
                              msgv1 = '1' ).

    zcl_l4a_message_fty=>_msg_vars_reader = reader.

    "act
    spy->from_t100_msg( i_msg = marker( )
                        i_type = 'S' ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _fty_spy=>t_raw_msgs( ( reader->result ) )
                                        act = spy->raw_msgs ).

  endmethod.
  method t100_msg_untyped_uses_type.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` ) ).

    final(reader) = new _vars_reader_stub( value #( ) ).

    reader->result = value #( msgid = 'ZMSG'
                              msgno = 001
                              msgv1 = '1' ).

    zcl_l4a_message_fty=>_msg_vars_reader = reader.

    "act
    spy->from_t100_msg( i_msg = marker( )
                        i_type = 'S' ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _fty_spy=>t_raw_msgs( ( value #( base reader->result
                                                                                     msgty = 'S' ) ) )
                                        act = spy->raw_msgs ).

  endmethod.
  method t100_dyn_msg_reads_dyn_vars.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` ) ).

    spy->raw_result = value #( ( marker( ) ) ).

    final(reader) = new _vars_reader_stub( value #( ) ).

    zcl_l4a_message_fty=>_msg_vars_reader = reader.

    final(msg) = marker( ).

    "act
    final(msgs) = spy->from_t100_dyn_msg( msg ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( reader->last_method eq `READ_T100_DYN`
                                               and reader->last_msg eq msg
                                               and msgs eq spy->raw_result ) ).

  endmethod.
  method t100_dyn_msg_typed_keeps_type.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` ) ).

    final(reader) = new _vars_reader_stub( value #( ) ).

    reader->result = value #( msgty = 'W'
                              msgid = 'ZMSG'
                              msgno = 001
                              msgv1 = '1' ).

    zcl_l4a_message_fty=>_msg_vars_reader = reader.

    "act
    spy->from_t100_dyn_msg( i_msg = marker( )
                            i_fallback_type = 'S' ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _fty_spy=>t_raw_msgs( ( reader->result ) )
                                        act = spy->raw_msgs ).

  endmethod.
  method t100_dyn_untyped_falls_back.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` ) ).

    final(reader) = new _vars_reader_stub( value #( ) ).

    reader->result = value #( msgid = 'ZMSG'
                              msgno = 001
                              msgv1 = '1' ).

    zcl_l4a_message_fty=>_msg_vars_reader = reader.

    "act
    spy->from_t100_dyn_msg( i_msg = marker( )
                            i_fallback_type = 'S' ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _fty_spy=>t_raw_msgs( ( value #( base reader->result
                                                                                     msgty = 'S' ) ) )
                                        act = spy->raw_msgs ).

  endmethod.
  method behv_msg_reads_behv_vars.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` ) ).

    spy->raw_result = value #( ( marker( ) ) ).

    final(reader) = new _vars_reader_stub( value #( ) ).

    zcl_l4a_message_fty=>_msg_vars_reader = reader.

    final(msg) = marker( ).

    "act
    final(msgs) = spy->from_behv_msg( msg ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( reader->last_method eq `READ_BEHV`
                                               and reader->last_msg eq msg
                                               and msgs eq spy->raw_result ) ).

  endmethod.
  method behv_msg_typed_keeps_type.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` ) ).

    final(reader) = new _vars_reader_stub( value #( ) ).

    reader->result = value #( msgty = 'W'
                              msgid = 'ZMSG'
                              msgno = 001
                              msgv1 = '1' ).

    zcl_l4a_message_fty=>_msg_vars_reader = reader.

    "act
    spy->from_behv_msg( i_msg = marker( )
                        i_fallback_type = 'S' ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _fty_spy=>t_raw_msgs( ( reader->result ) )
                                        act = spy->raw_msgs ).

  endmethod.
  method behv_msg_untyped_falls_back.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_RAW_MSG` ) ).

    final(reader) = new _vars_reader_stub( value #( ) ).

    reader->result = value #( msgid = 'ZMSG'
                              msgno = 001
                              msgv1 = '1' ).

    zcl_l4a_message_fty=>_msg_vars_reader = reader.

    "act
    spy->from_behv_msg( i_msg = marker( )
                        i_fallback_type = 'S' ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _fty_spy=>t_raw_msgs( ( value #( base reader->result
                                                                                     msgty = 'S' ) ) )
                                        act = spy->raw_msgs ).

  endmethod.
  method xco_msg_rets_stack_then_clone.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `STACK_AS_PRECEDING_LINE` ) ).

    spy->stack = value #( ( marker( ) ) ).

    final(message_fty) = new _message_fty_stub( ).

    message_fty->result = marker( ).

    zcl_l4a_message_fty=>_message_fty = message_fty.

    final(xco_msg) = xco_cp=>message( value #( msgty = 'W'
                                               msgid = 'ZMSG'
                                               msgno = 001 ) ).

    "act
    final(msgs) = spy->from_xco_msg( xco_msg ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( msgs eq value zif_l4a_logger=>t_messages( ( spy->stack[ 1 ] )
                                                                                         ( message_fty->result ) )
                                               and message_fty->last_xco eq xco_msg
                                               and spy->stack_types eq value _fty_spy=>t_types( ( 'W' ) ) ) ).

  endmethod.
  method xco_news_rets_stack_then_msgs.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `STACK_AS_PRECEDING_LINE` ) ).

    spy->stack = value #( ( marker( ) ) ).

    final(no_stack) = new _no_stack_spy( ).

    no_stack->result = value #( ( marker( ) ) ).

    zcl_l4a_message_fty=>_no_stack = no_stack.

    final(xco_msgs) = value _no_stack_spy=>t_xco_msgs( ( xco_cp=>message( value #( msgty = 'W'
                                                                                   msgid = 'ZMSG'
                                                                                   msgno = 001 ) ) )
                                                       ( xco_cp=>message( value #( msgty = 'E'
                                                                                   msgid = 'ZMSG'
                                                                                   msgno = 002 ) ) ) ).

    final(news) = cast if_xco_news( cl_abap_testdouble=>create( 'IF_XCO_NEWS' ) ).

    cl_abap_testdouble=>configure_call( news )->returning( value sxco_t_messages( for <m> in xco_msgs
                                                                                  ( <m> ) ) ).

    news->get_messages( ).

    "act
    final(msgs) = spy->from_xco_news( news ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( msgs eq value zif_l4a_logger=>t_messages( ( spy->stack[ 1 ] )
                                                                                         ( no_stack->result[ 1 ] )
                                                                                         ( no_stack->result[ 1 ] ) )
                                               and no_stack->xco_msgs eq xco_msgs
                                               and spy->stack_types eq value _fty_spy=>t_types( ( 'I' ) ) ) ).

  endmethod.
  method xco_text_passes_lines_to_news.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_XCO_NEWS` ) ).

    spy->news_result = value #( ( marker( ) ) ).

    final(lines) = cast if_xco_strings( cl_abap_testdouble=>create( 'IF_XCO_STRINGS' ) ).

    final(text) = cast if_xco_text( cl_abap_testdouble=>create( 'IF_XCO_TEXT' ) ).

    cl_abap_testdouble=>configure_call( text )->returning( lines ).

    text->get_lines( ).

    "act
    final(msgs) = spy->from_xco_text( text ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( spy->last_news eq lines
                                               and msgs eq spy->news_result ) ).

  endmethod.
  method caller_rets_calling_line.

    "act
    final(caller) = new zcl_l4a_message_fty( )->caller( ).

    "assert
    cl_abap_unit_assert=>assert_not_initial( caller ).

  endmethod.
  method stack_off_rets_nothing.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->_adding_stack_data = zcl_l4a_message_fty=>adding_stack_data-off.

    spy->stubbed = value #( ( `CALLER` )
                            ( `TYPE_OF` ) ).

    final(message_fty) = new _message_fty_stub( ).

    message_fty->result = marker( ).

    zcl_l4a_message_fty=>_message_fty = message_fty.

    "act
    final(msgs) = spy->stack_as_preceding_line( 'W' ).

    "assert
    cl_abap_unit_assert=>assert_initial( msgs ).

  endmethod.
  method stack_on_rets_caller_msg.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->_adding_stack_data = zcl_l4a_message_fty=>adding_stack_data-as_preceding_line.

    spy->stubbed = value #( ( `CALLER` )
                            ( `TYPE_OF` ) ).

    spy->caller_text = `X`.

    spy->type_result = cast #( cl_abap_testdouble=>create( 'ZIF_MESSAGE_TYPE' ) ).

    final(message_fty) = new _message_fty_stub( ).

    message_fty->result = marker( ).

    zcl_l4a_message_fty=>_message_fty = message_fty.

    "act
    final(msgs) = spy->stack_as_preceding_line( 'W' ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( msgs eq value zif_l4a_logger=>t_messages( ( message_fty->result ) )
                                               and message_fty->last_free_text eq `<    X    >`
                                               and message_fty->last_type eq spy->type_result
                                               and spy->type_of_types eq value _fty_spy=>t_types( ( 'W' ) ) ) ).

  endmethod.
  method type_of_cleans_then_converts.

    "arrange
    final(o) = new zcl_l4a_message_fty( ).

    final(type_severities) = new _type_severities_stub( ).

    type_severities->result = 'E'.

    zcl_l4a_message_fty=>_type_severities = type_severities.

    final(type_fty) = new _type_fty_stub( ).

    type_fty->result = cast #( cl_abap_testdouble=>create( 'ZIF_MESSAGE_TYPE' ) ).

    zcl_l4a_message_fty=>_type_fty = type_fty.

    "act
    final(result) = o->type_of( 'A' ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( result eq type_fty->result
                                               and type_severities->last_type eq 'A'
                                               and type_fty->last_old eq 'E' ) ).

  endmethod.
  method cause_absolute_lists_class.

    "arrange
    final(o) = new zcl_l4a_message_fty( ).

    final(no_stack) = new _no_stack_spy( ).

    no_stack->result = value #( ( marker( ) ) ).

    zcl_l4a_message_fty=>_no_stack = no_stack.

    final(cause) = new _exc( `cause` ).

    "act
    final(msgs) = o->assemble_cause_exc_messages( i_prev_exc = cause
                                                  i_type = 'W'
                                                  i_class_display = zcl_l4a_message_fty=>class_display-absolute_name
                                                  i_nesting_level = 1 ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( no_stack->charlike_calls eq value _no_stack_spy=>t_calls( type = 'W'
                                                                                                         ( free_text = |\|    { 'Caused by'(001) }| )
                                                                                                         ( free_text = |\|    { cl_abap_typedescr=>describe_by_object_ref( cause )->absolute_name }| )
                                                                                                         ( free_text = `|    cause` ) )
                                               and lines( msgs ) eq 3 ) ).

  endmethod.
  method cause_relative_lists_class.

    "arrange
    final(o) = new zcl_l4a_message_fty( ).

    final(no_stack) = new _no_stack_spy( ).

    zcl_l4a_message_fty=>_no_stack = no_stack.

    final(cause) = new _exc( `cause` ).

    "act
    o->assemble_cause_exc_messages( i_prev_exc = cause
                                    i_type = 'W'
                                    i_class_display = zcl_l4a_message_fty=>class_display-relative_name
                                    i_nesting_level = 1 ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _no_stack_spy=>t_calls( type = 'W'
                                                                            ( free_text = |\|    { 'Caused by'(001) }| )
                                                                            ( free_text = |\|    { cl_abap_typedescr=>describe_by_object_ref( cause )->get_relative_name( ) }| )
                                                                            ( free_text = `|    cause` ) )
                                        act = no_stack->charlike_calls ).

  endmethod.
  method cause_none_skips_class.

    "arrange
    final(o) = new zcl_l4a_message_fty( ).

    final(no_stack) = new _no_stack_spy( ).

    zcl_l4a_message_fty=>_no_stack = no_stack.

    "act
    o->assemble_cause_exc_messages( i_prev_exc = new _exc( `cause` )
                                    i_type = 'W'
                                    i_class_display = zcl_l4a_message_fty=>class_display-none
                                    i_nesting_level = 1 ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _no_stack_spy=>t_calls( type = 'W'
                                                                            ( free_text = |\|    { 'Caused by'(001) }| )
                                                                            ( free_text = `|    cause` ) )
                                        act = no_stack->charlike_calls ).

  endmethod.
  method cause_no_text_lists_class.

    "arrange
    final(o) = new zcl_l4a_message_fty( ).

    final(no_stack) = new _no_stack_spy( ).

    zcl_l4a_message_fty=>_no_stack = no_stack.

    final(cause) = new _exc( ).

    "act
    o->assemble_cause_exc_messages( i_prev_exc = cause
                                    i_type = 'W'
                                    i_class_display = zcl_l4a_message_fty=>class_display-none
                                    i_nesting_level = 1 ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _no_stack_spy=>t_calls( type = 'W'
                                                                            ( free_text = |\|    { 'Caused by'(001) }| )
                                                                            ( free_text = |\|    { cl_abap_typedescr=>describe_by_object_ref( cause )->absolute_name }| ) )
                                        act = no_stack->charlike_calls ).

  endmethod.
  method cause_nesting_indents.

    "arrange
    final(o) = new zcl_l4a_message_fty( ).

    final(no_stack) = new _no_stack_spy( ).

    zcl_l4a_message_fty=>_no_stack = no_stack.

    "act
    o->assemble_cause_exc_messages( i_prev_exc = new _exc( `cause` )
                                    i_type = 'W'
                                    i_class_display = zcl_l4a_message_fty=>class_display-none
                                    i_nesting_level = 2 ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _no_stack_spy=>t_calls( type = 'W'
                                                                            ( free_text = |\|        { 'Caused by'(001) }| )
                                                                            ( free_text = `|        cause` ) )
                                        act = no_stack->charlike_calls ).

  endmethod.
  method exc_absolute_lists_class.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_CHARLIKE` )
                            ( `FROM_MSG` ) ).

    spy->charlike_result = value #( ( marker( ) ) ).

    final(no_stack) = new _no_stack_spy( ).

    no_stack->result = value #( ( marker( ) ) ).

    zcl_l4a_message_fty=>_no_stack = no_stack.

    final(exc) = new _exc( `exception` ).

    "act
    final(msgs) = spy->assemble_exc_messages( i_class_display = zcl_l4a_message_fty=>class_display-absolute_name
                                              i_exc = exc
                                              i_type = 'E'
                                              i_cause_msgs = value #( ) ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( spy->charlike_calls eq value _fty_spy=>t_charlike_calls( ( free_text = cl_abap_typedescr=>describe_by_object_ref( exc )->absolute_name
                                                                                                          type = 'E' ) )
                                               and no_stack->last_msg eq exc
                                               and no_stack->last_type eq 'E'
                                               and spy->last_msg is initial
                                               and msgs eq value zif_l4a_logger=>t_messages( ( spy->charlike_result[ 1 ] )
                                                                                             ( no_stack->result[ 1 ] ) ) ) ).

  endmethod.
  method exc_relative_lists_class.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_CHARLIKE` )
                            ( `FROM_MSG` ) ).

    final(no_stack) = new _no_stack_spy( ).

    zcl_l4a_message_fty=>_no_stack = no_stack.

    final(exc) = new _exc( `exception` ).

    "act
    spy->assemble_exc_messages( i_class_display = zcl_l4a_message_fty=>class_display-relative_name
                                i_exc = exc
                                i_type = 'E'
                                i_cause_msgs = value #( ) ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value _fty_spy=>t_charlike_calls( ( free_text = cl_abap_typedescr=>describe_by_object_ref( exc )->get_relative_name( )
                                                                                  type = 'E' ) )
                                        act = spy->charlike_calls ).

  endmethod.
  method exc_none_uses_stacked_msg.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_CHARLIKE` )
                            ( `FROM_MSG` ) ).

    spy->msg_result = value #( ( marker( ) ) ).

    final(no_stack) = new _no_stack_spy( ).

    zcl_l4a_message_fty=>_no_stack = no_stack.

    final(exc) = new _exc( `exception` ).

    "act
    final(msgs) = spy->assemble_exc_messages( i_class_display = zcl_l4a_message_fty=>class_display-none
                                              i_exc = exc
                                              i_type = 'E'
                                              i_cause_msgs = value #( ) ).

    "assert
    cl_abap_unit_assert=>assert_true( xsdbool( spy->charlike_calls is initial
                                               and spy->last_msg eq exc
                                               and spy->last_msg_type eq 'E'
                                               and no_stack->last_msg is initial
                                               and msgs eq spy->msg_result ) ).

  endmethod.
  method exc_appends_causes.

    "arrange
    final(spy) = new _fty_spy( ).

    spy->stubbed = value #( ( `FROM_CHARLIKE` )
                            ( `FROM_MSG` ) ).

    spy->msg_result = value #( ( marker( ) ) ).

    final(causes) = value zif_l4a_logger=>t_messages( ( marker( ) )
                                                      ( marker( ) ) ).

    "act
    final(msgs) = spy->assemble_exc_messages( i_class_display = zcl_l4a_message_fty=>class_display-none
                                              i_exc = new _exc( `exception` )
                                              i_type = 'E'
                                              i_cause_msgs = causes ).

    "assert
    cl_abap_unit_assert=>assert_equals( exp = value zif_l4a_logger=>t_messages( ( spy->msg_result[ 1 ] )
                                                                                ( lines of causes ) )
                                        act = msgs ).

  endmethod.

endclass.
