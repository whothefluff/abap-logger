"! <p class="shorttext synchronized" lang="EN">Logger XCO Appender</p>
class zcl_l4a_bal_appender definition
                           public
                           create public.

  public section.

    interfaces: zif_l4a_appender.

    types t_name type string.

    types t_xco type ref to if_xco_cp_bal_log.

    types t_level type zif_l4a_config=>t_level.

    methods constructor
              importing
                i_name type zcl_l4a_bal_appender=>t_name optional
                i_xco type zcl_l4a_bal_appender=>t_xco.

    class-methods class_constructor.

  protected section.

    types: begin of t_level_map_entry,
             enum type zcl_l4a_bal_appender=>t_level,
             xco type ref to cl_xco_bal_level_of_detail,
           end of t_level_map_entry,
           t_level_map type hashed table of zcl_l4a_bal_appender=>t_level_map_entry with unique key enum.

    class-data _levels type zcl_l4a_bal_appender=>t_level_map.

    class-data _level like zif_l4a_config=>level value zif_l4a_config=>level.

    class-data _msg_vars_reader type ref to zcl_msg_vars_reader.

    data _name type zcl_l4a_bal_appender=>t_name.

    data _xco type zcl_l4a_bal_appender=>t_xco.

    data _events type zif_l4a_appender=>t_events.

endclass.
class zcl_l4a_bal_appender implementation.

  method constructor.

    _name = i_name.

    _xco = i_xco.

  endmethod.
  method class_constructor.

    "the level of detail increases from most important (1) to least important (5)

    _levels = value #( ( enum = _level-trace
                         xco = xco_cp_bal=>level_of_detail->five )
                       ( enum = _level-debug
                         xco = xco_cp_bal=>level_of_detail->four )
                       ( enum = _level-info
                         xco = xco_cp_bal=>level_of_detail->three )
                       ( enum = _level-notable
                         xco = xco_cp_bal=>level_of_detail->two )
                       ( enum = _level-vital
                         xco = xco_cp_bal=>level_of_detail->one )
                       ( enum = _level-off
                         xco = value #( ) ) ).

    _msg_vars_reader = new zcl_msg_vars_reader( new zcl_msg_type_severity_pairs( i_severity_of_default = if_abap_behv_message=>severity-information
                                                                                 i_type_of_default = xco_cp_message=>type->information->value ) ).

  endmethod.
  method zif_l4a_appender~append.

    "a message without type gets one from its severity, or is information
    _xco->add_message( is_symsg = _msg_vars_reader->read_behv( i_event->message( ) )
                       io_level_of_detail = _levels[ enum = i_event->level( ) ]-xco ).

    _events = value #( base _events
                       ( i_event ) ).

    if lines( _events ) gt 100. "keep only last few to avoid high memory usage (weak refs not released)

      delete _events to 1.

    endif.

    return me.

  endmethod.
  method zif_l4a_appender~events.

    return _events.

  endmethod.
  method zif_l4a_appender~name.

    return _name.

  endmethod.

endclass.
