"! <p class="shorttext synchronized" lang="EN">Business Application Logger</p>
interface zif_l4a_logger public.

  types: begin of t_key,
           object type balobj_d,
           sub_obj type balsubobj,
           ext_id type c length 100,
         end of t_key.

  types t_handle type balloghndl.

  types t_messages type standard table of ref to if_abap_behv_message with empty key.

  "! <p class="shorttext synchronized" lang="EN"></p>
  "!
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods key
            returning
              value(r_val) type zif_l4a_logger=>t_key.

  "! <p class="shorttext synchronized" lang="EN"></p>
  "!
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods handle
            returning
              value(r_val) type zif_l4a_logger=>t_handle.

  "! <p class="shorttext synchronized" lang="EN"></p>
  "!
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods is_vital_enabled
            returning
              value(r_val) type xsdboolean.

  "! <p class="shorttext synchronized" lang="EN"></p>
  "!
  "! @parameter i_msgs | <p class="shorttext synchronized" lang="EN"></p>
  methods vital
            importing
              i_msgs type zif_l4a_logger=>t_messages.

  "! <p class="shorttext synchronized" lang="EN"></p>
  "!
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods is_notable_enabled
            returning
              value(r_val) type xsdboolean.

  "! <p class="shorttext synchronized" lang="EN"></p>
  "!
  "! @parameter i_msgs | <p class="shorttext synchronized" lang="EN"></p>
  methods notable
            importing
              i_msgs type zif_l4a_logger=>t_messages.

  "! <p class="shorttext synchronized" lang="EN"></p>
  "!
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods is_info_enabled
            returning
              value(r_val) type xsdboolean.

  "! <p class="shorttext synchronized" lang="EN"></p>
  "!
  "! @parameter i_msgs | <p class="shorttext synchronized" lang="EN"></p>
  methods info
            importing
              i_msgs type zif_l4a_logger=>t_messages.

  "! <p class="shorttext synchronized" lang="EN"></p>
  "!
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods is_debug_enabled
            returning
              value(r_val) type xsdboolean.

  "! <p class="shorttext synchronized" lang="EN"></p>
  "!
  "! @parameter i_msgs | <p class="shorttext synchronized" lang="EN"></p>
  methods debug
            importing
              i_msgs type zif_l4a_logger=>t_messages.

  "! <p class="shorttext synchronized" lang="EN"></p>
  "!
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods is_trace_enabled
            returning
              value(r_val) type xsdboolean.

  "! <p class="shorttext synchronized" lang="EN"></p>
  "!
  "! @parameter i_msgs | <p class="shorttext synchronized" lang="EN"></p>
  methods trace
            importing
              i_msgs type zif_l4a_logger=>t_messages.

endinterface.
