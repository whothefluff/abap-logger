"! <p class="shorttext synchronized" lang="EN">Business Application Logger Appender</p>
interface zif_l4a_appender public.

  types t_event type ref to zcl_l4a_log_event.

  types t_events type standard table of zif_l4a_appender=>t_event with empty key.

  types t_name type string.

  "! <p class="shorttext synchronized" lang="EN">The (optional) name of this appender</p>
  "!
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN">Can be null</p>
  methods name
            returning
              value(r_val) type zif_l4a_appender=>t_name.

  "! <p class="shorttext synchronized" lang="EN">Adds a new event to this appender</p>
  "!
  "! @parameter i_event | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter r_self | <p class="shorttext synchronized" lang="EN"></p>
  methods append
            importing
              i_event type zif_l4a_appender=>t_event
            returning
              value(r_self) type ref to zif_l4a_appender.

  "! <p class="shorttext synchronized" lang="EN">Returns collection of all events processed by this appender</p>
  "!
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods events
            returning
              value(r_val) type zif_l4a_appender=>t_events.

endinterface.
