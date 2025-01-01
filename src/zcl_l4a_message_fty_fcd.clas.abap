"! <p class="shorttext synchronized" lang="EN">Factory Facade for Logger Message</p>
class zcl_l4a_message_fty_fcd definition
                              public
                              create public.

  public section.

    class-methods class_constructor.

    "! <p class="shorttext synchronized" lang="EN">Creates messages</p>
    class-data plain type ref to zif_l4a_message_fty read-only.

    "! <p class="shorttext synchronized" lang="EN">Creates messages adding a previous line with stack info</p>
    class-data with_stack_prefix type ref to zif_l4a_message_fty read-only.

  protected section.

endclass.
class zcl_l4a_message_fty_fcd implementation.

  method class_constructor.

    plain = new zcl_l4a_message_fty( zcl_l4a_message_fty=>adding_stack_data-off ).

    with_stack_prefix = new zcl_l4a_message_fty( zcl_l4a_message_fty=>adding_stack_data-as_preceding_line ).

  endmethod.

endclass.
