"! <p class="shorttext synchronized" lang="EN">Logger Service Provider</p>
class zcl_l4a_service_provider definition
                               public
                               create public.

  public section.

    interfaces zif_l4a_service_provider.

    methods constructor
              importing
                i_factory type ref to zif_l4a_logger_fty.

  protected section.

    data _factory type ref to zif_l4a_logger_fty.

endclass.
class zcl_l4a_service_provider implementation.

  method constructor.

    _factory = i_factory.

  endmethod.
  method zif_l4a_service_provider~logger_factory.

    return _factory.

  endmethod.

endclass.
