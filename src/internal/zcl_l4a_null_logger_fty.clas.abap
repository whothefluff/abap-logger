"! <p class="shorttext synchronized" lang="EN">Logger Factory for void Logger</p>
"! <p>Uses a singleton since it's not useful to have different references</p>
"! <p>Implements the interface so that it can be used to feed a
"! {@link ZIF_L4A_SERVICE_PROVIDER} provider</p>
class zcl_l4a_null_logger_fty definition
                              public
                              create public.

  public section.

    interfaces: zif_l4a_logger_fty.

    class-methods class_constructor.

    class-data instance type ref to zif_l4a_logger read-only.

  protected section.

endclass.
class zcl_l4a_null_logger_fty implementation.

  method class_constructor.

    instance = new zcl_l4a_null_logger( ).

  endmethod.
  method zif_l4a_logger_fty~logger.

    return instance.

  endmethod.

endclass.
