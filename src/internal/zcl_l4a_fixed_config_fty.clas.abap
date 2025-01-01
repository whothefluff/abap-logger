"! <p class="shorttext synchronized" lang="EN">Logger Fixed Values Configuration Factory</p>
class zcl_l4a_fixed_config_fty definition
                               public
                               create public.

  public section.

    interfaces: zif_l4a_config_fty.

    types t_config type ref to zif_l4a_config.

    methods constructor
              importing
                i_log_level type zif_l4a_config=>t_level.

  protected section.

    data _config type zcl_l4a_fixed_config_fty=>t_config.

endclass.
class zcl_l4a_fixed_config_fty implementation.

  method constructor.

    _config = new zcl_l4a_config( i_log_level ).

  endmethod.
  method zif_l4a_config_fty~config.

    return _config.

  endmethod.

endclass.
