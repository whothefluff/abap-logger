"! <p class="shorttext synchronized" lang="EN">DO - Logger Event</p>
class zcl_l4a_log_event definition
                        public
                        create public.

  public section.

    types t_logger_handle type zif_l4a_logger=>t_handle.

    types t_level type zif_l4a_config=>t_level.

    types t_message type ref to if_abap_behv_message.

    types t_instant type utclong.

    types t_source type ref to if_xco_cp_call_stack.

    methods constructor
              importing
                i_logger_handle type zcl_l4a_log_event=>t_logger_handle
                i_level type zcl_l4a_log_event=>t_level
                i_message type zcl_l4a_log_event=>t_message
                i_instant type zcl_l4a_log_event=>t_instant
                i_source type zcl_l4a_log_event=>t_source.

    "! <p class="shorttext synchronized" lang="EN">Returns the logger handle of this event</p>
    "!
    "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
    methods logger_handle
              returning
                value(r_val) type zcl_l4a_log_event=>t_logger_handle.

    "! <p class="shorttext synchronized" lang="EN">Returns the log level of this event</p>
    "!
    "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
    methods level
              returning
                value(r_val) type zcl_l4a_log_event=>t_level.

    "! <p class="shorttext synchronized" lang="EN">Returns the message of this event</p>
    "!
    "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
    methods message
              returning
                value(r_val) type zcl_l4a_log_event=>t_message.

    "! <p class="shorttext synchronized" lang="EN">Returns the moment this event occurred</p>
    "!
    "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
    methods instant
              returning
                value(r_val) type zcl_l4a_log_event=>t_instant.

    "! <p class="shorttext synchronized" lang="EN">Returns information about where this event occurred</p>
    "!
    "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
    methods source
              returning
                value(r_val) type zcl_l4a_log_event=>t_source.

  protected section.

    data _logger_handle type zcl_l4a_log_event=>t_logger_handle.

    data _level type zcl_l4a_log_event=>t_level.

    data _message type zcl_l4a_log_event=>t_message.

    data _instant type zcl_l4a_log_event=>t_instant.

    data _source type zcl_l4a_log_event=>t_source.

endclass.
class zcl_l4a_log_event implementation.

  method constructor.

    _logger_handle = i_logger_handle.

    _level = i_level.

    _message = i_message.

    _instant = i_instant.

    _source = i_source.

  endmethod.
  method instant.

    return _instant.

  endmethod.
  method level.

    return _level.

  endmethod.
  method logger_handle.

    return _logger_handle.

  endmethod.
  method message.

    return _message.

  endmethod.
  method source.

    return _source.

  endmethod.

endclass.
