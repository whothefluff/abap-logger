"! <p class="shorttext synchronized" lang="EN">Logger Factory</p>
interface zif_l4a_logger_fty public.

  "! <p class="shorttext synchronized" lang="EN">Returns a logger</p>
  "!
  "! @parameter i_key | <p class="shorttext synchronized" lang="EN"></p>
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods logger
            importing
              i_key type zif_l4a_logger=>t_key
            returning
              value(r_val) type ref to zif_l4a_logger.

endinterface.
