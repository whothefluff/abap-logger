"! <p class="shorttext synchronized" lang="EN">Logger Configuration</p>
interface zif_l4a_config public.

  types: begin of enum t_level structure level base type zl4a_log_level,
           "! <p class="shorttext synchronized" lang="EN"></p>
           off value cl_abap_math=>max_int4,
           "! <p class="shorttext synchronized" lang="EN">Indicates essential events and errors of a process</p>
           vital value 6000,
           "! <p class="shorttext synchronized" lang="EN">Denotes noteworthy steps and potential issues</p>
           notable value 5000,
           "! <p class="shorttext synchronized" lang="EN">General operational data</p>
           info value 4000,
           "! <p class="shorttext synchronized" lang="EN">Fine-grained information for diagnosing app behavior</p>
           debug value 3000,
           "! <p class="shorttext synchronized" lang="EN">Most granular level. For detailed tracing of execution flow</p>
           trace value 2000,
           "! <p class="shorttext synchronized" lang="EN"></p>
           all value is initial,
         end of enum t_level structure level.

  "! <p class="shorttext synchronized" lang="EN">Returns the configured log level</p>
  "!
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods current_level
            returning
              value(r_val) type zif_l4a_config=>t_level.

endinterface.
