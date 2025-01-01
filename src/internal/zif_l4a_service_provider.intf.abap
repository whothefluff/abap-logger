"! <p class="shorttext synchronized" lang="EN">Logger Service Provider</p>
interface zif_l4a_service_provider public.

  "! <p class="shorttext synchronized" lang="EN">Returns a Logger Factory</p>
  "!
  "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
  methods logger_factory
            returning
              value(r_val) type ref to zif_l4a_logger_fty.

endinterface.
