"! <p class="shorttext synchronized" lang="EN">XCO Logger Factory Builder Error</p>
class zcx_l4a_logger_fty_builder definition
                                 public
                                 inheriting from cx_no_check
                                 create public.

  public section.

    interfaces: if_t100_message,
                if_t100_dyn_msg.

    "! <p class="shorttext synchronized" lang="EN"></p>
    "!
    "! @parameter textid | <p class="shorttext synchronized" lang="EN"></p>
    "! @parameter previous | <p class="shorttext synchronized" lang="EN"></p>
    methods constructor
              importing
                textid like if_t100_message=>t100key optional
                previous like previous optional.

  protected section.

endclass.
class zcx_l4a_logger_fty_builder implementation.

  method constructor.

    super->constructor( previous = previous ).

    clear me->textid.

    if_t100_message~t100key = cond #( when textid is initial
                                      then if_t100_message=>default_textid
                                      else textid ).

  endmethod.

endclass.
