"! <p class="shorttext synchronized" lang="EN">Providers for Logger Service</p>
class zcl_l4a_service_providers definition
                                public
                                create public.

  public section.

    class-methods class_constructor.

    class-data xco_memory type ref to zif_l4a_service_provider read-only.

    class-data xco_db type ref to zif_l4a_service_provider read-only.

    class-data null type ref to zif_l4a_service_provider read-only.

  protected section.

endclass.
class zcl_l4a_service_providers implementation.

  method class_constructor.

    xco_memory = new zcl_l4a_service_provider( new zcl_l4a_cached_bal_logger_fty( i_cache = new zcl_l4a_logger_cache( )
                                                                                  i_xco_f = xco_cp_bal=>for->memory( )->log
                                                                                  i_config_f = new zcl_l4a_db_config_fty( ) ) ).

    xco_db = new zcl_l4a_service_provider( new zcl_l4a_cached_bal_logger_fty( i_cache = new zcl_l4a_logger_cache( )
                                                                              i_xco_f = xco_cp_bal=>for->database( )->log
                                                                              i_config_f = new zcl_l4a_db_config_fty( ) ) ).

    null = new zcl_l4a_service_provider( new zcl_l4a_null_logger_fty( ) ).

  endmethod.

endclass.
