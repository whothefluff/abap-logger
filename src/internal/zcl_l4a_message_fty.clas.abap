"! <p class="shorttext synchronized" lang="EN">Logger Message Factory</p>
class zcl_l4a_message_fty definition
                          public
                          create public.

  public section.

    interfaces: zif_l4a_message_fty.

    aliases: from_bapiret for zif_l4a_message_fty~from_bapiret,
             from_charlike for zif_l4a_message_fty~from_charlike,
             from_sy for zif_l4a_message_fty~from_sy,
             from_exception for zif_l4a_message_fty~from_exception,
             from_raw_msg for zif_l4a_message_fty~from_raw_msg,
             from_msg for zif_l4a_message_fty~from_msg,
             from_t100_msg for zif_l4a_message_fty~from_t100_msg,
             from_t100_dyn_msg for zif_l4a_message_fty~from_t100_dyn_msg,
             from_behv_msg for zif_l4a_message_fty~from_behv_msg,
             from_xco_msg for zif_l4a_message_fty~from_xco_msg,
             from_xco_news for zif_l4a_message_fty~from_xco_news,
             from_xco_text for zif_l4a_message_fty~from_xco_text,
             chaining_level for zif_l4a_message_fty~chaining_level,
             class_display for zif_l4a_message_fty~class_display.

    types: begin of enum t_adding_stack_data structure adding_stack_data,
             as_preceding_line value 1,
             off value is initial,
           end of enum t_adding_stack_data structure adding_stack_data.

    class-methods class_constructor.

    methods constructor
              importing
                i_adding_stack_data type zcl_l4a_message_fty=>t_adding_stack_data default adding_stack_data-as_preceding_line.

  protected section.

    methods caller
              returning
                value(r_val) type string.

    methods stack_as_preceding_line
              importing
                i_type type symsg-msgty
              returning
                value(r_val) type zif_l4a_logger=>t_messages.

    "! <p class="shorttext synchronized" lang="EN">Returns the type instance of a classic type</p>
    "! Types A and X become error: a message can't have them
    "!
    "! @parameter i_type | <p class="shorttext synchronized" lang="EN">Classic type</p>
    "! @parameter r_val | <p class="shorttext synchronized" lang="EN">Type</p>
    methods type_of
              importing
                i_type type symsgty
              returning
                value(r_val) type ref to zif_message_type.

    "! <p class="shorttext synchronized" lang="EN"></p>
    "! Returns the final collection of exception messages
    "! <br/>
    "! The first message <strong>can</strong> be the stack info (depends on
    "! {@link .DATA:_ADDING_STACK_DATA})
    "! <br/>
    "! The next message <strong>can</strong> be the class name (depends on
    "! {@link .METH:ASSEMBLE_EXC_MESSAGES.DATA:I_CLASS_DISPLAY})
    "! <br/>
    "! The next message, and the only message that will <strong>always</strong> be there,
    "! is the one in {@link .METH:ASSEMBLE_EXC_MESSAGES.DATA:I_EXC}
    "! <br/>
    "! Last, any existing {@link .METH:ASSEMBLE_EXC_MESSAGES.DATA:I_CAUSE_MSGS} are added at the end
    "!
    "! @parameter i_class_display | <p class="shorttext synchronized" lang="EN"></p>
    "! @parameter i_exc | <p class="shorttext synchronized" lang="EN"></p>
    "! @parameter i_type | <p class="shorttext synchronized" lang="EN"></p>
    "! @parameter i_cause_msgs | <p class="shorttext synchronized" lang="EN"></p>
    "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
    methods assemble_exc_messages
              importing
                i_class_display type zif_l4a_message_fty=>t_class_display
                i_exc type ref to cx_root
                i_type type symsgty
                i_cause_msgs type zif_l4a_logger=>t_messages
              returning
                value(r_val) type zif_l4a_logger=>t_messages.

    "! <p class="shorttext synchronized" lang="EN"></p>
    "! Returns a collection of messages consisting of a "Caused by" line and then,
    "! depending on {@link .METH:ASSEMBLE_EXC_MESSAGES.DATA:I_CAUSE_MSGS} and the
    "! {@link .METH:ASSEMBLE_EXC_MESSAGES.DATA:I_EXC} message, either the class name
    "! or the exception message (or both)
    "! <br/>
    "! It never adds stack information
    "!
    "! @parameter i_prev_exc | <p class="shorttext synchronized" lang="EN"></p>
    "! @parameter i_type | <p class="shorttext synchronized" lang="EN"></p>
    "! @parameter i_class_display | <p class="shorttext synchronized" lang="EN"></p>
    "! @parameter i_nesting_level | <p class="shorttext synchronized" lang="EN"></p>
    "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
    methods assemble_cause_exc_messages
              importing
                i_prev_exc type ref to cx_root
                i_type type symsgty
                i_class_display type zif_l4a_message_fty=>t_class_display
                i_nesting_level type i
              returning
                value(r_val) type zif_l4a_logger=>t_messages.

    data _adding_stack_data type zcl_l4a_message_fty=>t_adding_stack_data.

    class-data _no_stack type ref to zif_l4a_message_fty.

    class-data _message_fty type ref to zcl_message_fty.

    class-data _type_fty type ref to zcl_message_type_fty.

    class-data _type_severities type ref to zcl_msg_type_severity_pairs.

    class-data _msg_vars_reader type ref to zcl_msg_vars_reader.

endclass.
class zcl_l4a_message_fty implementation.

  method class_constructor.

    _no_stack = new zcl_l4a_message_fty( adding_stack_data-off ).

    _message_fty = new zcl_message_fty( ).

    _type_fty = new zcl_message_type_fty( ).

    _type_severities = new zcl_msg_type_severity_pairs( ).

    _msg_vars_reader = new zcl_msg_vars_reader( _type_severities ).

  endmethod.
  method constructor.

    _adding_stack_data = i_adding_stack_data.

  endmethod.
  method zif_l4a_message_fty~from_bapiret.

    "the method is meant to work with both tables and structures as long as they have
    "the usual components

    "! Dynamic itab to be used when the argument is a not an internal table
    data aux_t type ref to data.

    field-symbols <itab> type any table.

    final(arg_type) = cl_abap_typedescr=>describe_by_data( i_bapi_return ).

    if arg_type->kind eq cl_abap_typedescr=>kind_table.

      assign i_bapi_return to <itab>.

    else.

      final(aux_tty) = cl_abap_tabledescr=>get( cast #( arg_type ) ).

      create data aux_t type handle aux_tty.

      assign aux_t->* to <itab>.

      <itab> = value #( ( i_bapi_return ) ).

    endif.

    data(msgs) = value zif_l4a_logger=>t_messages( ).

    loop at <itab> assigning field-symbol(<e>).

      assign <e>-('TYPE') to field-symbol(<type>) else unassign.

      final(effective_type) = cond symsgty( when <type> is assigned
                                                 and <type> is not initial
                                            then exact #( <type> )
                                            else i_fallback_type ).

      data(collected_rc) = 0.

      assign <e>-('ID') to field-symbol(<id>) else unassign.

      collected_rc += sy-subrc.

      assign <e>-('NUMBER') to field-symbol(<no>) else unassign.

      collected_rc += sy-subrc.

      assign <e>-('MESSAGE_V1') to field-symbol(<msgv1>) else unassign.

      collected_rc += sy-subrc.

      assign <e>-('MESSAGE_V2') to field-symbol(<msgv2>) else unassign.

      collected_rc += sy-subrc.

      assign <e>-('MESSAGE_V3') to field-symbol(<msgv3>) else unassign.

      collected_rc += sy-subrc.

      assign <e>-('MESSAGE_V4') to field-symbol(<msgv4>) else unassign.

      collected_rc += sy-subrc.

      assign <e>-('MESSAGE') to field-symbol(<text>) else unassign.

      "a Message Class message takes precedence over a free message, if both are used
      if collected_rc eq 0
         and <id> is not initial. "unlike <id>, <no> can be initial, see 'MEPO 000'

        msgs = value #( base msgs
                        ( lines of cast zif_l4a_message_fty( me )->from_raw_msg( value #( msgty = effective_type
                                                                                          msgid = exact #( <id> )
                                                                                          msgno = exact #( <no> )
                                                                                          msgv1 = exact #( <msgv1> )
                                                                                          msgv2 = exact #( <msgv2> )
                                                                                          msgv3 = exact #( <msgv3> )
                                                                                          msgv4 = exact #( <msgv4> ) ) ) ) ).

      elseif <text> is assigned
             and <text> is not initial.

        msgs = value #( base msgs
                        ( lines of cast zif_l4a_message_fty( me )->from_charlike( i_free_text = <text>
                                                                                  i_type = effective_type ) ) ).

      else.

        raise exception new cx_parameter_invalid( parameter = `I_BAPI_RETURN` ).

      endif.

    endloop.

    return msgs.

  endmethod.
  method zif_l4a_message_fty~from_charlike.

    "this implementation gets rid of leading and trailing blanks for variable values
    "if blanks are needed, the variables should be replaced before calling the method

    final(replaced_text) = reduce string( let replacements = filter #( i_replacements except where key eq value #( ) ) in
                                          init t = exact string( i_free_text )
                                          for <r> in replacements
                                          next t = replace( val = t
                                                            sub = <r>-key
                                                            with = condense( <r>-val )
                                                            occ = 0 ) ).

    return value #( ( lines of stack_as_preceding_line( i_type ) )
                    ( _message_fty->from_string( i_free_text = replaced_text
                                                 i_type = type_of( i_type ) ) ) ).

  endmethod.
  method zif_l4a_message_fty~from_sy.

    "read the system fields before building the stack line
    final(sy_type) = sy-msgty.

    final(msg) = _message_fty->from_system_message( ).

    return value #( ( lines of stack_as_preceding_line( sy_type ) )
                    ( msg ) ).

  endmethod.
  method zif_l4a_message_fty~from_exception.

    "with this implementation the MSG key for the causes are lost in exchange of the readability of the separator

    if not ( i_levels eq chaining_level-none ). "i.e. 'some'

      data(cause_msgs) = value zif_l4a_logger=>t_messages( ).

      data(prev) = i_exc->previous.

      "counted by hand: SY-INDEX in the condition still holds the previous pass (or whatever was there before the loop)
      data(level) = 0.

      while prev is bound
            and ( i_levels eq chaining_level-all
                  or level lt conv i( i_levels ) ). "n levels

        level += 1.

        cause_msgs = value #( base cause_msgs
                              ( lines of assemble_cause_exc_messages( i_prev_exc = prev
                                                                      i_type = i_type
                                                                      i_class_display = i_class_display
                                                                      i_nesting_level = level ) ) ).

        prev = prev->previous.

      endwhile.

    endif.

    return assemble_exc_messages( i_class_display = i_class_display
                                  i_exc = i_exc
                                  i_type = i_type
                                  i_cause_msgs = cause_msgs ).

  endmethod.
  method zif_l4a_message_fty~from_raw_msg.

    return value #( ( lines of stack_as_preceding_line( i_msg-msgty ) )
                    ( _message_fty->from_variables( i_msg ) ) ).

  endmethod.
  method zif_l4a_message_fty~from_msg.

    final(vars) = _msg_vars_reader->read_basic( i_msg ).

    return cast zif_l4a_message_fty( me )->from_raw_msg( value #( base vars
                                                                  msgty = cond #( when vars-msgty is not initial
                                                                                  then vars-msgty
                                                                                  else i_type ) ) ).

  endmethod.
  method zif_l4a_message_fty~from_t100_msg.

    final(vars) = _msg_vars_reader->read_t100( i_msg ).

    return cast zif_l4a_message_fty( me )->from_raw_msg( value #( base vars
                                                                  msgty = cond #( when vars-msgty is not initial
                                                                                  then vars-msgty
                                                                                  else i_type ) ) ).

  endmethod.
  method zif_l4a_message_fty~from_t100_dyn_msg.

    final(vars) = _msg_vars_reader->read_t100_dyn( i_msg ).

    return cast zif_l4a_message_fty( me )->from_raw_msg( value #( base vars
                                                                  msgty = cond #( when vars-msgty is not initial
                                                                                  then vars-msgty
                                                                                  else i_fallback_type ) ) ).

  endmethod.
  method zif_l4a_message_fty~from_behv_msg.

    final(vars) = _msg_vars_reader->read_behv( i_msg ).

    return cast zif_l4a_message_fty( me )->from_raw_msg( value #( base vars
                                                                  msgty = cond #( when vars-msgty is not initial
                                                                                  then vars-msgty
                                                                                  else i_fallback_type ) ) ).

  endmethod.
  method zif_l4a_message_fty~from_xco_msg.

    return value #( ( lines of stack_as_preceding_line( i_msg->value-msgty ) )
                    ( _message_fty->clone_xco( i_msg ) ) ).

  endmethod.
  method zif_l4a_message_fty~from_xco_news.

    "one stack line for the whole news, none for each of its messages
    return value #( ( lines of stack_as_preceding_line( 'I' ) )
                    ( lines of value #( for <m> in i_news->get_messages( )
                                        ( lines of _no_stack->from_xco_msg( <m> ) ) ) ) ).

  endmethod.
  method zif_l4a_message_fty~from_xco_text.

    final(l) = i_text->get_lines( ).

    return cast zif_l4a_message_fty( me )->from_xco_news( l ).

  endmethod.
  method caller.

    constants calling_procedure type i value 2.

    final(stack) = xco_cp=>current->call_stack->full( )->from->last_occurrence_of( xco_cp_call_stack=>line_pattern->method( )->where_class_name_equals( 'ZCL_L4A_MESSAGE_FTY' ) )->from->position( calling_procedure )->to->position( 1 ).

    final(lines) = stack->as_text( xco_cp_call_stack=>format->adt( )->with_line_number_flavor( xco_cp_call_stack=>line_number_flavor->source ) )->get_lines( )->value.

    return lines[ 1 ].

  endmethod.
  method stack_as_preceding_line.

    if _adding_stack_data eq adding_stack_data-as_preceding_line.

      return value #( ( _message_fty->from_string( i_free_text = |<    { caller( ) }    >|
                                                   i_type = type_of( i_type ) ) ) ).

    endif.

  endmethod.
  method type_of.

    return _type_fty->from_old( _type_severities->clean_type( i_type ) ).

  endmethod.
  method assemble_cause_exc_messages.

    return value #( let sep = reduce #( init s type string
                                        for i = 0 until i eq i_nesting_level
                                        next s &&= `    ` )
                        prev_text = condense( i_prev_exc->get_text( ) )
                        prev_class = cl_abap_typedescr=>describe_by_object_ref( i_prev_exc ) in
                    ( lines of _no_stack->from_charlike( i_free_text = |\|{ sep }{ 'Caused by'(001) }|
                                                         i_type = i_type ) )
                    ( lines of cond #( when i_class_display eq class_display-absolute_name
                                            or prev_text is initial "if the text is empty, at least add the class line
                                       then _no_stack->from_charlike( i_free_text = |\|{ sep }{ prev_class->absolute_name }|
                                                                      i_type = i_type )
                                       when i_class_display eq class_display-relative_name
                                       then _no_stack->from_charlike( i_free_text = |\|{ sep }{ prev_class->get_relative_name( ) }|
                                                                      i_type = i_type ) ) )
                    ( lines of cond #( when prev_text is not initial
                                       then _no_stack->from_charlike( i_free_text = |\|{ sep }{ prev_text }|
                                                                      i_type = i_type ) ) ) ).

  endmethod.
  method assemble_exc_messages.

    return value #( ( lines of cond #( when i_class_display eq class_display-absolute_name
                                       then from_charlike( i_free_text = cl_abap_typedescr=>describe_by_object_ref( i_exc )->absolute_name
                                                           i_type = i_type )
                                       when i_class_display eq class_display-relative_name
                                       then from_charlike( i_free_text = cl_abap_typedescr=>describe_by_object_ref( i_exc )->get_relative_name( )
                                                           i_type = i_type ) ) )
                    ( lines of cond #( when i_class_display eq class_display-none "since no class name was displayed, no stack has been added so far
                                       then from_msg( i_msg = i_exc
                                                      i_type = i_type )
                                       else _no_stack->from_msg( i_msg = i_exc
                                                                 i_type = i_type ) ) )
                    ( lines of i_cause_msgs ) ).

  endmethod.

endclass.
