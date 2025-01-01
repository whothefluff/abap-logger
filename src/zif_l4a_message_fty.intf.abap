"! <p class="shorttext synchronized" lang="EN">Logger Message Factory</p>
interface zif_l4a_message_fty public.

  types: begin of enum t_chaining_level structure chaining_level,
           all value -1,
           one value 1,
           two value 2,
           three value 3,
           four value 4,
           five value 5,
           none value is initial,
         end of enum t_chaining_level structure chaining_level.

  types: begin of enum t_class_display structure class_display,
           absolute_name value 2,
           relative_name value 1,
           none value is initial,
         end of enum t_class_display structure class_display.

  types: begin of t_replacement,
           key type string,
           val type string,
         end of t_replacement,
         t_replacements type hashed table of zif_l4a_message_fty=>t_replacement with unique key key.

  "! <p class="shorttext synchronized" lang="EN">Returns a new Message from the system structure</p>
  "!
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods from_sy default ignore
            returning
              value(r_val) type zif_l4a_logger=>t_messages.

  "! <p class="shorttext synchronized" lang="EN"></p>
  "!
  "! @parameter i_msg | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods from_raw_msg default ignore
            importing
              i_msg type symsg
            returning
              value(r_val) type zif_l4a_logger=>t_messages.

  "! <p class="shorttext synchronized" lang="EN">Returns a new Message from a barebones message</p>
  "! Will not have a defining Message Class
  "!
  "! @parameter i_msg | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter i_type | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods from_msg default ignore
            importing
              i_msg type ref to if_message
              i_type type symsgty
            returning
              value(r_val) type zif_l4a_logger=>t_messages.

  "! <p class="shorttext synchronized" lang="EN">Returns a new Message from a message</p>
  "!
  "! @parameter i_msg | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter i_type | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods from_t100_msg default ignore
            importing
              i_msg type ref to if_t100_message
              i_type type symsgty
            returning
              value(r_val) type zif_l4a_logger=>t_messages.

  "! <p class="shorttext synchronized" lang="EN">Returns a new Message from a fully specified message</p>
  "!
  "! @parameter i_msg | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter i_fallback_type | <p class="shorttext synchronized" lang="EN">Type to use if not found in the instance</p>
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods from_t100_dyn_msg default ignore
            importing
              i_msg type ref to if_t100_dyn_msg
              i_fallback_type type symsgty default 'I'
            returning
              value(r_val) type zif_l4a_logger=>t_messages.

  "! <p class="shorttext synchronized" lang="EN">Returns a new Message from a behavior message</p>
  "!
  "! @parameter i_msg | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter i_fallback_type | <p class="shorttext synchronized" lang="EN">Type to use if not found in the instance</p>
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods from_behv_msg default ignore
            importing
              i_msg type ref to if_abap_behv_message
              i_fallback_type type symsgty default 'I'
            returning
              value(r_val) type zif_l4a_logger=>t_messages.

  "! <p class="shorttext synchronized" lang="EN">Returns a new Message from a BAPI return structure</p>
  "!
  "! @parameter i_bapi_return | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter i_fallback_type | <p class="shorttext synchronized" lang="EN">Type to use if not found in the structure</p>
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  "! @raising cx_parameter_invalid | <p class="shorttext synchronized" lang="EN">Thrown when a row has neither a message nor a text</p>
  methods from_bapiret default ignore
            importing
              i_bapi_return type any
              i_fallback_type type symsgty default 'I'
            returning
              value(r_val) type zif_l4a_logger=>t_messages
            raising
              cx_parameter_invalid.

  "! <p class="shorttext synchronized" lang="EN"></p>
  "!
  "! @parameter i_exc | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter i_type | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter i_levels | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter i_class_display | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods from_exception default ignore
            importing
              i_exc type ref to cx_root
              i_type type symsgty default 'E'
              i_levels type zif_l4a_message_fty=>t_chaining_level default chaining_level-none
              i_class_display type zif_l4a_message_fty=>t_class_display default class_display-absolute_name
            returning
              value(r_val) type zif_l4a_logger=>t_messages.

  "! <p class="shorttext synchronized" lang="EN">Returns a new Message using a free texts</p>
  "! Will not have a defining Message Class
  "!
  "! @parameter i_free_text | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter i_replacements | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter i_type | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods from_charlike default ignore
            importing
              i_free_text type clike
              i_replacements type zif_l4a_message_fty=>t_replacements optional
              i_type type symsgty
            returning
              value(r_val) type zif_l4a_logger=>t_messages.

  "! <p class="shorttext synchronized" lang="EN"></p>
  "!
  "! @parameter i_msg | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods from_xco_msg default ignore
            importing
              i_msg type ref to if_xco_message
            returning
              value(r_val) type zif_l4a_logger=>t_messages.

  "! <p class="shorttext synchronized" lang="EN"></p>
  "!
  "! @parameter i_text | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods from_xco_text default ignore
            importing
              i_text type ref to if_xco_text
            returning
              value(r_val) type zif_l4a_logger=>t_messages.

  "! <p class="shorttext synchronized" lang="EN"></p>
  "!
  "! @parameter i_news | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods from_xco_news default ignore
            importing
              i_news type ref to if_xco_news
            returning
              value(r_val) type zif_l4a_logger=>t_messages.

endinterface.
