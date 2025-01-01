"! <p class="shorttext synchronized" lang="EN">Virtual fields for ZU_L4A_LoggerConfig</p>
"! Set values of {@link ZU_L4A_LOGGERCONFIG.HIDEHEADERID} and {@link ZU_L4A_LOGGERCONFIG.HIDESECTIONID}
class zcl_v_l4a_logger_config definition
                              public
                              create public.

  public section.

    interfaces: if_sadl_exit_calc_element_read.

    class-methods class_constructor.

  protected section.

    class-data _fields type string_table.

endclass.
class zcl_v_l4a_logger_config implementation.

  method class_constructor.

    _fields = value #( ( to_upper( `HideHeaderId` ) )
                       ( to_upper( `HideSectionId` ) ) ).

  endmethod.
  method if_sadl_exit_calc_element_read~calculate.

    types original_data type standard table of ZU_L4A_LoggerConfig with empty key.

    final(original_data) = corresponding original_data( it_original_data ).

    loop at original_data reference into final(e).

      final(header_field) = _fields[ 1 ].

      if line_exists( it_requested_calc_elements[ table_line = header_field ] ).

        select single @abap_true
          from ZU_L4A_LoggerConfig
          where Id eq @e->Id
          into @final(hide_header_id).

        ct_calculated_data[ sy-tabix ]-(header_field) = xsdbool( hide_header_id ne abap_true ).

      endif.

      final(section_field) = _fields[ 2 ].

      if line_exists( it_requested_calc_elements[ table_line = section_field ] ).

        select single @abap_true
          from ZU_L4A_LoggerConfig
          where Id eq @e->Id
          into @final(show_section_id).

        ct_calculated_data[ sy-tabix ]-(section_field) = xsdbool( show_section_id eq abap_true ).

      endif.

    endloop.

  endmethod.
  method if_sadl_exit_calc_element_read~get_calculation_info.

    et_requested_orig_elements = cond #( when iv_entity eq to_upper( `ZU_L4A_LoggerConfig` )
                                              and filter #( it_requested_calc_elements using key primary_key in _fields where table_line eq table_line ) is not initial
                                         then value #( ( `ID` ) ) ).

  endmethod.

endclass.
