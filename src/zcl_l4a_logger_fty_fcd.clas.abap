"! <p class="shorttext synchronized" lang="EN">Factory Facade for Loggers</p>
"!
"! Entry point for the logging API
"! <br/>
"! Might use different implementations at different points in time
class zcl_l4a_logger_fty_fcd definition
                             public
                             create public.

  public section.

    class-methods class_constructor.

    "! <p class="shorttext synchronized" lang="EN">Returns a builder to create your own factory</p>
    "!
    "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
    class-methods builder
                    returning
                      value(r_val) type ref to zif_l4a_logger_fty_builder.

    "! <p class="shorttext synchronized" lang="EN">This factory creates loggers that don't do anything</p>
    class-data null type ref to zif_l4a_logger_fty read-only.

    "! <p class="shorttext synchronized" lang="EN">This factory creates loggers that save messages for later</p>
    class-data persistent type ref to zif_l4a_logger_fty read-only.

    "! <p class="shorttext synchronized" lang="EN">This factory creates loggers with messages that dissapear</p>
    class-data transient type ref to zif_l4a_logger_fty read-only.

  protected section.

    class-data _factory_factory type ref to zcl_l4a_bal_logger_fty_fty.

endclass.
class zcl_l4a_logger_fty_fcd implementation.

  method class_constructor.

    null = zcl_l4a_service_providers=>null->logger_factory( ).

    persistent = zcl_l4a_service_providers=>xco_db->logger_factory( ).

    transient = zcl_l4a_service_providers=>xco_memory->logger_factory( ).

    _factory_factory = new zcl_l4a_bal_logger_fty_fty( ).

  endmethod.
  method builder.

    return new zcl_l4a_bal_logger_fty_builder( _factory_factory ).

  endmethod.

endclass.
