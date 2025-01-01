"! <p class="shorttext synchronized" lang="EN">XCO Logger Factory Builder</p>
"!
"! Has a simple cycle:
"! <ol>
"! <li>Creating new builder</li>
"! <li>Configuring builder</li>
"! <li>Building and discarding</li>
"! </ol>
"!
"! Which means a single builder can only be built once
class zcl_l4a_bal_logger_fty_builder definition
                                     public
                                     create public.

  public section.

    interfaces: zif_l4a_logger_fty_builder.

    types t_factory_factory type ref to zcl_l4a_bal_logger_fty_fty.

    class-methods class_constructor.

    methods constructor
              importing
                i_factory_factory type zcl_l4a_bal_logger_fty_builder=>t_factory_factory.

  protected section.

    types: begin of _t_cfg,
             level type zif_l4a_config=>t_level,
             fty type ref to zif_l4a_config_fty,
           end of _t_cfg,
           _t_cfgs type hashed table of zcl_l4a_bal_logger_fty_builder=>_t_cfg with unique key level.

    class-data _cfgs type zcl_l4a_bal_logger_fty_builder=>_t_cfgs.

    "! <p class="shorttext synchronized" lang="EN">Processes steps of Build method in order</p>
    class-data _build_pipeline type ref to object.

    class-data _build_pipeline_context_f type ref to object.

    data _factory_factory type zcl_l4a_bal_logger_fty_builder=>t_factory_factory.

    data _cfg_f type ref to zif_l4a_config_fty.

    data _xco_f type ref to if_xco_cp_bal_log_factory.

    data _was_built type abap_bool.

endclass.
class zcl_l4a_bal_logger_fty_builder implementation.

  method class_constructor.

    _cfgs = value #( ( level = zif_l4a_config=>level-vital
                       fty = new zcl_l4a_fixed_config_fty( zif_l4a_config=>level-vital ) )
                     ( level = zif_l4a_config=>level-notable
                       fty = new zcl_l4a_fixed_config_fty( zif_l4a_config=>level-notable ) )
                     ( level = zif_l4a_config=>level-info
                       fty = new zcl_l4a_fixed_config_fty( zif_l4a_config=>level-info ) )
                     ( level = zif_l4a_config=>level-debug
                       fty = new zcl_l4a_fixed_config_fty( zif_l4a_config=>level-debug ) )
                     ( level = zif_l4a_config=>level-trace
                       fty = new zcl_l4a_fixed_config_fty( zif_l4a_config=>level-trace ) ) ).

    _build_pipeline = new not_built_check( )->next( new readiness_check( )->next( new factory_creation( )->next( new invalidation( ) ) ) ).

    _build_pipeline_context_f = new build_step_context_f( ).

  endmethod.
  method constructor.

    _factory_factory = i_factory_factory.

  endmethod.
  method zif_l4a_logger_fty_builder~build.

    final(context) = cast build_step_context_f( _build_pipeline_context_f )->get( i_was_built = _was_built
                                                                                  i_xco_f = _xco_f
                                                                                  i_cfg_f = _cfg_f ).

    cast build_step( _build_pipeline )->start( context ).

    _was_built = context->data-was_built.

    _xco_f = context->data-xco_f.

    _cfg_f = context->data-cfg_f.

    return context->data-result.

  endmethod.
  method zif_l4a_logger_fty_builder~persistent.

    _xco_f = _factory_factory->database_f( ).

    return me.

  endmethod.
  method zif_l4a_logger_fty_builder~transient.

    _xco_f = _factory_factory->memory_f( ).

    return me.

  endmethod.
  method zif_l4a_logger_fty_builder~for_vital.

    _cfg_f = _cfgs[ level = zif_l4a_config=>level-vital ]-fty.

    return me.

  endmethod.
  method zif_l4a_logger_fty_builder~for_notable.

    _cfg_f = _cfgs[ level = zif_l4a_config=>level-notable ]-fty.

    return me.

  endmethod.
  method zif_l4a_logger_fty_builder~for_info.

    _cfg_f = _cfgs[ level = zif_l4a_config=>level-info ]-fty.

    return me.

  endmethod.
  method zif_l4a_logger_fty_builder~for_debug.

    _cfg_f = _cfgs[ level = zif_l4a_config=>level-debug ]-fty.

    return me.

  endmethod.
  method zif_l4a_logger_fty_builder~for_trace.

    _cfg_f = _cfgs[ level = zif_l4a_config=>level-trace ]-fty.

    return me.

  endmethod.

endclass.
