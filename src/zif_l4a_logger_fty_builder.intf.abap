"! <p class="shorttext synchronized" lang="EN">Logger Factory Builder</p>
interface zif_l4a_logger_fty_builder public.

  "! <p class="shorttext synchronized" lang="EN">Returns the factory</p>
  "!
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods build
            returning
              value(r_val) type ref to zif_l4a_logger_fty.

  "! <p class="shorttext synchronized" lang="EN">Sets for creation of a factory of transient logger</p>
  "!
  "! @parameter r_self | <p class="shorttext synchronized" lang="EN"></p>
  methods transient
            returning
              value(r_self) type ref to zif_l4a_logger_fty_builder.

  "! <p class="shorttext synchronized" lang="EN">Sets for creation of a factory of transient logger</p>
  "!
  "! @parameter r_self | <p class="shorttext synchronized" lang="EN"></p>
  methods persistent
            returning
              value(r_self) type ref to zif_l4a_logger_fty_builder.

  "! <p class="shorttext synchronized" lang="EN">Sets for creation of a factory a fixed level of detail</p>
  "!
  "! @parameter r_self | <p class="shorttext synchronized" lang="EN"></p>
  methods for_trace
            returning
              value(r_self) type ref to zif_l4a_logger_fty_builder.

  "! <p class="shorttext synchronized" lang="EN">Sets for creation of a factory a fixed level of detail</p>
  "!
  "! @parameter r_self | <p class="shorttext synchronized" lang="EN"></p>
  methods for_debug
            returning
              value(r_self) type ref to zif_l4a_logger_fty_builder.

  "! <p class="shorttext synchronized" lang="EN">Sets for creation of a factory a fixed level of detail</p>
  "!
  "! @parameter r_self | <p class="shorttext synchronized" lang="EN"></p>
  methods for_info
            returning
              value(r_self) type ref to zif_l4a_logger_fty_builder.

  "! <p class="shorttext synchronized" lang="EN">Sets for creation of a factory a fixed level of detail</p>
  "!
  "! @parameter r_self | <p class="shorttext synchronized" lang="EN"></p>
  methods for_notable
            returning
              value(r_self) type ref to zif_l4a_logger_fty_builder.

  "! <p class="shorttext synchronized" lang="EN">Sets for creation of a factory a fixed level of detail</p>
  "!
  "! @parameter r_self | <p class="shorttext synchronized" lang="EN"></p>
  methods for_vital
            returning
              value(r_self) type ref to zif_l4a_logger_fty_builder.

endinterface.
