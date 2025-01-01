"! <p class="shorttext synchronized" lang="EN">Logger with empty implementation</p>
class zcl_l4a_null_logger definition
                          public
                          create public.

  public section.

    interfaces zif_l4a_logger.

  protected section.

endclass.
class zcl_l4a_null_logger implementation.

  method zif_l4a_logger~key.

    return value #( ).

  endmethod.
  method zif_l4a_logger~handle.

    return value #( ).

  endmethod.
  method zif_l4a_logger~info.

    return.

  endmethod.
  method zif_l4a_logger~debug.

    return.

  endmethod.
  method zif_l4a_logger~trace.

    return.

  endmethod.
  method zif_l4a_logger~is_info_enabled.

    return abap_false.

  endmethod.
  method zif_l4a_logger~is_debug_enabled.

    return abap_false.

  endmethod.
  method zif_l4a_logger~is_trace_enabled.

    return abap_false.

  endmethod.
  method zif_l4a_logger~is_notable_enabled.

    return abap_false.

  endmethod.
  method zif_l4a_logger~is_vital_enabled.

    return abap_false.

  endmethod.
  method zif_l4a_logger~notable.

    return.

  endmethod.
  method zif_l4a_logger~vital.

    return.

  endmethod.

endclass.
