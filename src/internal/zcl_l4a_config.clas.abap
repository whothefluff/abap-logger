"! <p class="shorttext synchronized" lang="EN">DO - Logger Configuration</p>
class zcl_l4a_config definition
                     public
                     create public.

  public section.

    interfaces: zif_l4a_config.

    types t_level type zif_l4a_config=>t_level.

    methods constructor
              importing
                i_level type zcl_l4a_config=>t_level.

  protected section.

    data _level type zcl_l4a_config=>t_level.

endclass.
class zcl_l4a_config implementation.

  method constructor.

    _level = i_level.

  endmethod.
  method zif_l4a_config~current_level.

    return _level.

  endmethod.

endclass.
