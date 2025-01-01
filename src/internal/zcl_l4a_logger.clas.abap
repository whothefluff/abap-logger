"! <p class="shorttext synchronized" lang="EN">Basic Logger delegating to an Appender</p>
class zcl_l4a_logger definition
                     public
                     create public.

  public section.

    interfaces: zif_l4a_logger.

    aliases: handle for zif_l4a_logger~handle.

    types t_level type zif_l4a_config=>t_level.

    types t_events type standard table of ref to zcl_l4a_log_event with empty key.

    methods constructor
              importing
                i_handle type zif_l4a_logger=>t_handle
                i_key type zif_l4a_logger=>t_key
                i_appender type ref to zif_l4a_appender
                i_config type ref to zif_l4a_config.

    "! <p class="shorttext synchronized" lang="EN">Adds a new message to this log and saves</p>
    "!
    "! @parameter i_msgs | <p class="shorttext synchronized" lang="EN"></p>
    "! @parameter i_level | <p class="shorttext synchronized" lang="EN"></p>
    methods add_msgs
              importing
                i_msgs type zif_l4a_logger=>t_messages
                i_level type zcl_l4a_logger=>t_level.

    "! <p class="shorttext synchronized" lang="EN">Returns true if the supplied level is currently configured</p>
    "!
    "! @parameter i_level | <p class="shorttext synchronized" lang="EN"></p>
    "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
    methods is_enabled_for_level
              importing
                i_level type zcl_l4a_logger=>t_level
              returning
                value(r_val) type xsdboolean.

    "! <p class="shorttext synchronized" lang="EN">Returns the events processed by this logger</p>
    "!
    "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
    methods events
              returning
                value(r_val) type zcl_l4a_logger=>t_events.

  protected section.

    class-data _level like zif_l4a_config=>level value zif_l4a_config=>level.

    data _key type zif_l4a_logger=>t_key.

    data _handle type zif_l4a_logger=>t_handle.

    data _config type ref to zif_l4a_config.

    data _appender type ref to zif_l4a_appender.

endclass.
class zcl_l4a_logger implementation.

  method constructor.

    _key = i_key.

    _handle = i_handle.

    _config = i_config.

    _appender = i_appender.

  endmethod.
  method zif_l4a_logger~key.

    return _key.

  endmethod.
  method zif_l4a_logger~handle.

    return _handle.

  endmethod.
  method zif_l4a_logger~vital.

    add_msgs( i_msgs = i_msgs
              i_level = _level-vital ).

  endmethod.
  method zif_l4a_logger~notable.

    add_msgs( i_msgs = i_msgs
              i_level = _level-notable ).

  endmethod.
  method zif_l4a_logger~info.

    add_msgs( i_msgs = i_msgs
              i_level = _level-info ).

  endmethod.
  method zif_l4a_logger~debug.

    add_msgs( i_msgs = i_msgs
              i_level = _level-debug ).

  endmethod.
  method zif_l4a_logger~trace.

    add_msgs( i_msgs = i_msgs
              i_level = _level-trace ).

  endmethod.
  method add_msgs.

    constants calling_procedure type i value 2.

    if is_enabled_for_level( i_level ).

      final(stack) = xco_cp=>current->call_stack->full( )->from->last_occurrence_of( xco_cp_call_stack=>line_pattern->method( )->where_class_name_equals( 'ZCL_L4A_LOGGER' ) )->from->position( calling_procedure ).

      loop at i_msgs reference into final(m) where table_line is bound.

        _appender->append( new zcl_l4a_log_event( i_logger_handle = handle( )
                                                  i_level = i_level
                                                  i_message = m->*
                                                  i_instant = utclong_current( )
                                                  i_source = stack ) ).

      endloop.

    endif.

  endmethod.
  method zif_l4a_logger~is_vital_enabled.

    return is_enabled_for_level( _level-vital ).

  endmethod.
  method zif_l4a_logger~is_notable_enabled.

    return is_enabled_for_level( _level-notable ).

  endmethod.
  method zif_l4a_logger~is_info_enabled.

    return is_enabled_for_level( _level-info ).

  endmethod.
  method zif_l4a_logger~is_debug_enabled.

    return is_enabled_for_level( _level-debug ).

  endmethod.
  method zif_l4a_logger~is_trace_enabled.

    return is_enabled_for_level( _level-trace ).

  endmethod.
  method is_enabled_for_level.

    return xsdbool( i_level ge _config->current_level( ) ).

  endmethod.
  method events.

    return _appender->events( ).

  endmethod.

endclass.
