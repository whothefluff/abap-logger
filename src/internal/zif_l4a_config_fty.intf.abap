"! <p class="shorttext synchronized" lang="EN">Logger Configuration Factory</p>
interface zif_l4a_config_fty public.

  "! <p class="shorttext synchronized" lang="EN">Returns a configuration instance</p>
  "!
  "! @parameter i_key | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods config
            importing
              i_key type zif_l4a_logger=>t_key
            returning
              value(r_val) type ref to zif_l4a_config.

endinterface.
