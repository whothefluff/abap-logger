"! <p class="shorttext synchronized" lang="EN">Logger DB Configuration Factory</p>
class zcl_l4a_db_config_fty definition
                            public
                            create public.

  public section.

    interfaces: zif_l4a_config_fty.

    methods constructor.

  protected section.

    data _user type zl4a_user.

endclass.
class zcl_l4a_db_config_fty implementation.

  method constructor.

    _user = xco_cp=>sy->user( )->name.

  endmethod.
  method zif_l4a_config_fty~config.

    read entities of ZU_L4A_LoggerConfig
      entity LoggerConfiguration
        execute GetActiveLogLevel
        from value #( ( %param = value #( Object = i_key-object
                                          SubObject = i_key-sub_obj
                                          ExternalId = i_key-ext_id
                                          UserName = _user ) ) )
      result final(result).

    return new zcl_l4a_config( conv #( result[ 1 ]-%param-Val ) ).

  endmethod.

endclass.
