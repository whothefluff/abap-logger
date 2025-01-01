class _txbufdb definition deferred for testing.

class _mockeml definition deferred for testing.

class _lhc_LoggerConfiguration definition deferred for testing.

"! <p class="shorttext synchronized" lang="EN">Parent</p>
class lhc_LoggerConfiguration definition ##CLASS_FINAL
                              inheriting from cl_abap_behavior_handler
                              friends _txbufdb _mockeml _lhc_LoggerConfiguration.

  private section.

    methods get_instance_authorizations for instance authorization
              importing
                request requested_authorizations for LoggerConfiguration
              result
                result.

    "! <p class="shorttext synchronized" lang="EN">Validation</p>
    methods levelMatchesWildcards for validate on save
              importing
                keys for LoggerConfiguration~levelMatchesWildcards.

    "! <p class="shorttext synchronized" lang="EN">Validation</p>
    methods noDuplicates for validate on save
              importing
                keys for LoggerConfiguration~noDuplicates.

    "! <p class="shorttext synchronized" lang="EN">Function</p>
    methods GetFromNaturalId for read
              importing
                keys for function LoggerConfiguration~GetFromNaturalId request requested_fields
              result
                result.

    "! <p class="shorttext synchronized" lang="EN">Function</p>
    methods GetActiveLogLevel for read
              importing
                keys for function LoggerConfiguration~GetActiveLogLevel
              result
                result.

endclass.
class lhc_LoggerConfiguration implementation.

  method get_instance_authorizations.

    return.

  endmethod.
  method levelMatchesWildcards.

    reported-LoggerConfiguration = value #( for <k> in keys
                                            ( %tky = value #( %is_draft = <k>-%is_draft
                                                              %pky = value #( %key = <k>-%key ) )
                                              %state_area = `levelMatchesWildcards` ) ).

    read entities of ZR_L4A_LoggerConfig in local mode
      entity LoggerConfiguration
        fields ( Object SubObject ExternalId SpecificityLevel LoggingLevel )
        with corresponding #( keys )
      result final(result).

    loop at result reference into final(r).

      if r->*-%data-SpecificityLevel eq 0.

        if not ( r->*-%data-Object eq '*'
                 and r->*-%data-SubObject eq '*'
                 and r->*-%data-ExternalId eq '*' ).

          failed-LoggerConfiguration = value #( base failed-LoggerConfiguration
                                                ( %tky = r->*-%tky ) ).

          reported-LoggerConfiguration = value #( base reported-LoggerConfiguration
                                                  ( %tky = r->*-%tky
                                                    %op = value #( %element = value #( %field = value #( Object = if_abap_behv=>mk-on
                                                                                                         SubObject = if_abap_behv=>mk-on
                                                                                                         ExternalId = if_abap_behv=>mk-on ) ) )
                                                    %msg = new zcl_text_symbol_message( i_text_symbol = 'For level 0, all fields should be *'(V01)
                                                                                        i_type = zcl_message_type_fty=>error )
                                                    %state_area = `levelMatchesWildcards` ) ).

        endif.

      elseif r->*-%data-SpecificityLevel eq 1.

        if not ( r->*-%data-Object ne '*'
                 and r->*-%data-SubObject eq '*'
                 and r->*-%data-ExternalId eq '*' ).

          failed-LoggerConfiguration = value #( base failed-LoggerConfiguration
                                                ( %tky = r->*-%tky ) ).

          reported-LoggerConfiguration = value #( base reported-LoggerConfiguration
                                                  ( %tky = r->*-%tky
                                                    %op = value #( %element = value #( %field = value #( SubObject = if_abap_behv=>mk-on
                                                                                                         ExternalId = if_abap_behv=>mk-on ) ) )
                                                    %msg = new zcl_text_symbol_message( i_text_symbol = 'For level 1, Sub object and External Id should be *'(V02)
                                                                                        i_type = zcl_message_type_fty=>error )
                                                    %state_area = `levelMatchesWildcards` ) ).

        endif.

      elseif r->*-%data-SpecificityLevel eq 2.

        if not ( r->*-%data-Object ne '*'
                 and r->*-%data-SubObject ne '*'
                 and r->*-%data-ExternalId eq '*' ).

          failed-LoggerConfiguration = value #( base failed-LoggerConfiguration
                                                ( %tky = r->*-%tky ) ).

          reported-LoggerConfiguration = value #( base reported-LoggerConfiguration
                                                  ( %tky = r->*-%tky
                                                    %op = value #( %element = value #( %field = value #( ExternalId = if_abap_behv=>mk-on ) ) )
                                                    %msg = new zcl_text_symbol_message( i_text_symbol = 'For level 2, External Id should be *'(V03)
                                                                                        i_type = zcl_message_type_fty=>error )
                                                    %state_area = `levelMatchesWildcards` ) ).

        endif.

      elseif r->*-%data-SpecificityLevel eq 3.

        if not ( r->*-%data-Object ne '*'
                 and r->*-%data-SubObject ne '*'
                 and r->*-%data-ExternalId ne '*' ).

          failed-LoggerConfiguration = value #( base failed-LoggerConfiguration
                                                ( %tky = r->*-%tky ) ).

          reported-LoggerConfiguration = value #( base reported-LoggerConfiguration
                                                  ( %tky = r->*-%tky
                                                    %op = value #( %element = value #( %field = value #( Object = if_abap_behv=>mk-on
                                                                                                         SubObject = if_abap_behv=>mk-on
                                                                                                         ExternalId = if_abap_behv=>mk-on ) ) )
                                                    %msg = new zcl_text_symbol_message( i_text_symbol = 'For level 3, no fields should be *'(V04)
                                                                                        i_type = zcl_message_type_fty=>error )
                                                    %state_area = `levelMatchesWildcards` ) ).

        endif.

      endif.

    endloop.

  endmethod.
  method noDuplicates.

    types existing_entries type sorted table of ZM_L4A_LoggerNaturalId with non-unique key table_line.

    read entities of ZR_L4A_LoggerConfig in local mode
      entity LoggerConfiguration
        fields ( Object SubObject ExternalId )
        with corresponding #( keys )
      result final(natural_ids_of_incoming).

    read entities of ZR_L4A_LoggerConfig in local mode
      entity LoggerConfiguration
        execute GetFromNaturalId
        from corresponding #( natural_ids_of_incoming
                              mapping %param = %data )
        request value #( Object = if_abap_behv=>mk-on
                         SubObject = if_abap_behv=>mk-on
                         ExternalId = if_abap_behv=>mk-on )
        result final(found_nat_ids).

    final(existing_entries) = value existing_entries( for <r> in found_nat_ids where ( %param-%is_draft eq if_abap_behv=>mk-off )
                                                      ( corresponding #( <r>-%param ) ) ).

    final(existing_entities) = filter #( natural_ids_of_incoming in existing_entries where %data-Object eq Object
                                                                                           and %data-SubObject eq SubObject
                                                                                           and %data-ExternalId eq ExternalId ).

    failed-LoggerConfiguration = value #( for <e> in existing_entities
                                          ( %tky = value #( %is_draft = <e>-%is_draft
                                                            %pky = value #( %key = <e>-%key ) ) ) ).

    reported-LoggerConfiguration = value #( "delete all messages
                                            ( lines of value #( for <k> in keys
                                                                ( %tky = value #( %is_draft = <k>-%is_draft
                                                                                  %pky = value #( %key = <k>-%key ) )
                                                                  %state_area = `duplicateNaturalId` ) ) )
                                            "add messages
                                            ( lines of value #( for <e> in existing_entities
                                                                ( %tky = value #( %is_draft = <e>-%is_draft
                                                                                  %pky = value #( %key = <e>-%key ) )
                                                                  %op = value #( %element = value #( %field = value #( Object = if_abap_behv=>mk-on
                                                                                                                       SubObject = if_abap_behv=>mk-on
                                                                                                                       ExternalId = if_abap_behv=>mk-on ) ) )
                                                                  %msg = new zcl_text_symbol_message( i_text_symbol = 'This field combination is already created'(V05)
                                                                                                      i_type = zcl_message_type_fty=>error )
                                                                  %state_area = `duplicateNaturalId` ) ) ) ).

  endmethod.
  method GetFromNaturalId.

    types: begin of key_aux,
             cid type c length 255,
             object type ZR_L4A_LoggerConfig-Object,
             sub_object type ZR_L4A_LoggerConfig-SubObject,
             external_id type ZR_L4A_LoggerConfig-ExternalId,
           end of key_aux,
           keys_aux type standard table of key_aux with empty key.

    types: begin of result_raw,
             cid type c length 255,
             id type ZR_L4A_LoggerConfig-Id,
             object type ZR_L4A_LoggerConfig-Object,
             sub_object type ZR_L4A_LoggerConfig-SubObject,
             external_id type ZR_L4A_LoggerConfig-ExternalId,
           end of result_raw,
           results_raw type sorted table of result_raw with non-unique key id.

    constants initial_id type ZR_L4A_LoggerConfig-Id value is initial.

    "'corresponding' with a nested mapping of %param runs into a weird ABAP bug (as always)
    final(keys_aux) = value keys_aux( for <k> in keys
                                      ( cid = <k>-%cid
                                        object = <k>-%param-Object
                                        sub_object = <k>-%param-SubObject
                                        external_id = <k>-%param-ExternalId ) ).

    select keys_aux~cid,
           tab~Id,
           tab~Object,
           tab~SubObject,
           tab~ExternalId
      from @keys_aux as keys_aux
      left outer join ZR_L4A_LoggerConfig as tab
        on keys_aux~object eq tab~Object
           and keys_aux~sub_object eq tab~SubObject
           and keys_aux~external_id eq tab~ExternalId
      into table @final(results_raw_aux).

    final(results_raw) = conv results_raw( results_raw_aux ).

    read entities of ZR_L4A_LoggerConfig in local mode
      entity LoggerConfiguration
        from value #( for groups found_id of <f> in filter #( results_raw except where Id eq initial_id )
                      group by <f>-id
                      ( %tky = value #( Id = found_id )
                        %control = corresponding #( requested_fields ) ) )
      result final(found_entities)
      failed failed.

    "one entity can be the answer to several requests
    result = value #( for <r> in results_raw
                      for <e> in found_entities where ( %key-Id eq <r>-id )
                      ( %cid = <r>-cid
                        %param = <e> ) ).

    failed-LoggerConfiguration = value #( base failed-LoggerConfiguration
                                          for <nf> in filter #( results_raw where Id eq initial_id )
                                          ( %cid = <nf>-cid
                                            %op = value #( %action = value #( GetFromNaturalId = if_abap_behv=>mk-on ) )
                                            %fail = value #( cause = if_abap_behv=>cause-not_found ) ) ).

  endmethod.
  method GetActiveLogLevel.

    types: begin of active_config,
             cid type abp_behv_cid,
             user_name type ZR_L4A_LoggerUserConfig-UserName,
             id type ZR_L4A_LoggerConfig-Id,
             logging_level type ZR_L4A_LoggerConfig-LoggingLevel,
           end of active_config,
           active_configs type standard table of active_config with empty key.

    data(active_configs) = value active_configs( ).

    loop at keys reference into final(key).

      select Id,
             LoggingLevel,
             SpecificityLevel
        from ZP_L4A_MatchingLoggerConfig( Object = @key->*-%param-Object,
                                          SubObject = @key->*-%param-SubObject,
                                          ExternalId = @key->*-%param-ExternalId )
        order by SpecificityLevel descending
        into table @final(matches) up to 1 rows.

      active_configs = value #( base active_configs
                                ( cid = key->*-%cid
                                  user_name = key->*-%param-UserName
                                  id = value #( matches[ 1 ]-Id optional )
                                  logging_level = value #( matches[ 1 ]-LoggingLevel default conv zl4a_log_level( zif_l4a_config=>level-vital ) ) ) ). "even the catch-all entry can be missing

    endloop.

    read entities of ZR_L4A_LoggerConfig in local mode
      entity LoggerUserConfiguration
        fields ( LoggingLevel )
        with value #( for <c> in active_configs
                      ( %tky = value #( Up__Id = <c>-id
                                        UserName = <c>-user_name ) ) )
      result final(user_overrides).

    result = value #( for <c> in active_configs
                      ( %cid = <c>-cid
                        %param = value #( Val = value #( user_overrides[ key entity %key-Up__Id = <c>-id
                                                                                    %key-UserName = <c>-user_name ]-%data-LoggingLevel default <c>-logging_level ) ) ) ).

  endmethod.

endclass.
