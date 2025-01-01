"! <p class="shorttext synchronized" lang="EN">Logger Factory with caching for XCO Loggers</p>
"! When a key is found in the cache, it is returned. If not, a new instance is created and
"! stored in the cache for future reads
class zcl_l4a_cached_bal_logger_fty definition
                                    public
                                    create public.

  public section.

    interfaces: zif_l4a_logger_fty.

    types t_xco_f type ref to if_xco_cp_bal_log_factory.

    types t_cache type ref to zcl_l4a_logger_cache.

    types t_config_f type ref to zif_l4a_config_fty.

    "! <p class="shorttext synchronized" lang="EN">Creates a new factory using existing cache and configuration</p>
    "!
    "! @parameter i_xco_f | <p class="shorttext synchronized" lang="EN"></p>
    "! @parameter i_cache | <p class="shorttext synchronized" lang="EN"></p>
    "! @parameter i_config_f | <p class="shorttext synchronized" lang="EN"></p>
    methods constructor
              importing
                i_xco_f type zcl_l4a_cached_bal_logger_fty=>t_xco_f
                i_cache type zcl_l4a_cached_bal_logger_fty=>t_cache
                i_config_f type zcl_l4a_cached_bal_logger_fty=>t_config_f.

    "! <p class="shorttext synchronized" lang="EN">Creates a new Logger ignoring the cache</p>
    "! Will throw an exception if the BAL Object is not created using ABAP for Cloud lang ver
    "!
    "! @parameter i_key | <p class="shorttext synchronized" lang="EN"></p>
    "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
    methods create
              importing
                i_key type zif_l4a_logger=>t_key
              returning
                value(r_val) type ref to zif_l4a_logger.

  protected section.

    data _xco_f type zcl_l4a_cached_bal_logger_fty=>t_xco_f.

    data _cache type zcl_l4a_cached_bal_logger_fty=>t_cache.

    data _config_f type zcl_l4a_cached_bal_logger_fty=>t_config_f.

endclass.
class zcl_l4a_cached_bal_logger_fty implementation.

  method constructor.

    _xco_f = i_xco_f.

    _cache = i_cache.

    _config_f = i_config_f.

  endmethod.
  method zif_l4a_logger_fty~logger.

    return cond #( when _cache->exists( i_key )
                   then _cache->get( i_key )
                   else _cache->add( create( i_key ) ) ).

  endmethod.
  method create.

    final(xco_bal_log) = _xco_f->create( iv_object = i_key-object
                                         iv_subobject = i_key-sub_obj
                                         iv_external_id = i_key-ext_id ).

    return new zcl_l4a_logger( i_handle = xco_bal_log->handle
                               i_key = i_key
                               i_appender = new zcl_l4a_bal_appender( xco_bal_log )
                               i_config = _config_f->config( i_key ) ).

  endmethod.

endclass.
