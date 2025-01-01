*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

class _xco_logger_factory definition deferred.

class xco_logger_factory definition ##CLASS_FINAL
                         create public
                         friends _xco_logger_factory.

  public section.

    interfaces: zif_l4a_logger_fty.

    types t_xco_f type ref to if_xco_cp_bal_log_factory.

    types t_config_f type ref to zif_l4a_config_fty.

    methods constructor
              importing
                i_xco_f type xco_logger_factory=>t_xco_f
                i_config_f type xco_logger_factory=>t_config_f.

  protected section.

    data _xco_f type xco_logger_factory=>t_xco_f.

    data _config_f type xco_logger_factory=>t_config_f.

endclass.
class build_step_context definition
                         create public.

  public section.

    types: begin of t_data,
             was_built type abap_bool,
             xco_f type ref to if_xco_cp_bal_log_factory,
             cfg_f type ref to zif_l4a_config_fty,
             result type ref to zif_l4a_logger_fty,
           end of t_data.

    methods constructor
              importing
                i_data type build_step_context=>t_data.

    data data type build_step_context=>t_data.

endclass.
class build_step_context_f definition
                           create public.

  public section.

    methods get
              importing
                i_was_built type abap_bool
                i_xco_f type ref to if_xco_cp_bal_log_factory
                i_cfg_f type ref to zif_l4a_config_fty
              returning
                value(r_val) type ref to build_step_context.

endclass.
interface build_step.

  methods next
            importing
              i_next_step type ref to build_step
            returning
              value(r_self) type ref to build_step.

  methods start
            importing
              i_context type ref to build_step_context.

endinterface.
class build_step_base definition
                      abstract
                      create public.

  public section.

    interfaces: build_step.

    aliases: next for build_step~next.

  protected section.

    methods _execute abstract
              importing
                i_context type ref to build_step_context.

    data _next type ref to build_step.

endclass.
class not_built_check definition
                      inheriting from build_step_base
                      create public.

  protected section.

    methods _execute redefinition.

endclass.
class readiness_check definition
                      inheriting from build_step_base
                      create public.

  protected section.

    methods _execute redefinition.

endclass.
class factory_creation definition
                       inheriting from build_step_base
                       create public.

  protected section.

    methods _execute redefinition.

endclass.
class invalidation definition
                   inheriting from build_step_base
                   create public.

  protected section.

    methods _execute redefinition.

endclass.

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

class xco_logger_factory implementation.

  method constructor.

    _xco_f = i_xco_f.

    _config_f = i_config_f.

  endmethod.
  method zif_l4a_logger_fty~logger.

    final(xco) = _xco_f->create( iv_object = i_key-object
                                 iv_subobject = i_key-sub_obj
                                 iv_external_id = i_key-ext_id ).

    return new zcl_l4a_logger( i_handle = xco->handle
                               i_key = i_key
                               i_appender = new zcl_l4a_bal_appender( xco )
                               i_config = _config_f->config( i_key ) ).

  endmethod.

endclass.
class build_step_context implementation.

  method constructor.

    data = i_data.

  endmethod.

endclass.
class build_step_context_f implementation.

  method get.

    return new build_step_context( value #( cfg_f = i_cfg_f
                                            xco_f = i_xco_f
                                            was_built = i_was_built ) ).

  endmethod.

endclass.
class build_step_base implementation.

  method build_step~next.

    _next = i_next_step.

    return me.

  endmethod.
  method build_step~start.

    _execute( i_context ).

    if _next is bound.

      _next->start( i_context ).

    endif.

  endmethod.

endclass.
class not_built_check implementation.

  method _execute.

    if i_context->data-was_built eq abap_true.

      raise exception new zcx_l4a_logger_fty_builder( ).

    endif.

  endmethod.

endclass.
class readiness_check implementation.

  method _execute.

    if i_context->data-cfg_f is not bound
       or i_context->data-xco_f is not bound.

      raise exception new zcx_l4a_logger_fty_builder( ).

    endif.

  endmethod.

endclass.
class factory_creation implementation.

  method _execute.

    i_context->data-result = new xco_logger_factory( i_xco_f = i_context->data-xco_f
                                                     i_config_f = i_context->data-cfg_f ).

  endmethod.

endclass.
class invalidation implementation.

  method _execute.

    i_context->data-xco_f = value #( ).

    i_context->data-cfg_f = value #( ).

    i_context->data-was_built = abap_true.

  endmethod.

endclass.
