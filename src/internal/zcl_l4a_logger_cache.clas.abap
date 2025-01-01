"! <p class="shorttext synchronized" lang="EN">Logger Cache</p>
"! Saves instances of {@link ZIF_L4A_LOGGER} for reuse during
"! a single internal session
class zcl_l4a_logger_cache definition
                           public
                           create public.

  public section.

    methods exists
              importing
                i_key type zif_l4a_logger=>t_key
              returning
                value(r_val) type xsdboolean.

    methods get
              importing
                i_key type zif_l4a_logger=>t_key
              returning
                value(r_val) type ref to zif_l4a_logger
              raising
                cx_sy_itab_line_not_found.

    methods add
              importing
                i_logger type ref to zif_l4a_logger
              returning
                value(r_val) type ref to zif_l4a_logger.

  protected section.

    types: begin of t_entry,
             key type zif_l4a_logger=>t_key,
             ref type ref to zif_l4a_logger,
           end of t_entry,
           t_map type hashed table of zcl_l4a_logger_cache=>t_entry with unique key key.

    class-data _data type zcl_l4a_logger_cache=>t_map.

endclass.
class zcl_l4a_logger_cache implementation.

  method get.

    return _data[ key = i_key ]-ref.

  endmethod.
  method add.

    try.

      _data = value #( base _data
                       ( key = i_logger->key( )
                         ref = i_logger ) ).

    catch cx_sy_itab_duplicate_key ##NO_HANDLER. "ignore if it already exists

    endtry.

    return get( i_logger->key( ) ).

  endmethod.
  method exists.

    return xsdbool( line_exists( _data[ key = i_key ] ) ).

  endmethod.

endclass.
