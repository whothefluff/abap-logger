# abap-logger

Application log for ABAP Cloud: one line per entry, and log levels that change in production without a transport.

## Why

The usual ABAP log needs three function modules, a handle and a message class for a single line.
So it logs either nothing or everything, and the one entry you need was behind an `if debug eq abap_true`.

Here:

- **One line per entry.**
  No handles, no save call, no message class for a free text.
- **Real log levels.**
  `vital`, `notable`, `info`, `debug` and `trace`, like in every other language since the nineties.
- **Levels at runtime.**
  Per object, subobject and external ID, with wildcards, and even for a single user.
  The RAP service for the Fiori app is part of the repo.
- **Everything is a message.**
  Exceptions with all their causes, RAP messages, `bapiret2`, XCO, system fields and plain text.
- **Harmless in tests.**
  A transient logger leaves no trace in the database, and the null logger does nothing at all.
- **Pure ABAP Cloud.**
  Released APIs only, and with a C1 release of its own.

## Examples

### One class per log

Every combination of object and subobject gets a tiny facade, and the rest of the code only knows that class.
So a Where-Used list in the IDE finds every place that writes to this log, and the two names exist only once.

```abap
"! <p class="shorttext synchronized" lang="EN">Logger Factory Facade for Order Imports</p>
"!
"! Makes every use of this object and subobject visible in the Where-Used list
class zcl_order_import_log_fcd definition
                               public
                               create public.

  public section.

    "! <p class="shorttext synchronized" lang="EN">Returns the logger for ZORDERS-IMPORT</p>
    "!
    "! @parameter i_ext_id | <p class="shorttext synchronized" lang="EN"></p>
    "! @parameter r_val | <p class="shorttext synchronized" lang="EN"></p>
    class-methods logger
                    importing
                      i_ext_id type zif_l4a_logger=>t_key-ext_id optional
                    returning
                      value(r_val) type ref to zif_l4a_logger.

  protected section.

endclass.
class zcl_order_import_log_fcd implementation.

  method logger.

    return zcl_l4a_logger_fty_fcd=>persistent->logger( value #( object = 'ZORDERS'
                                                                sub_obj = 'IMPORT'
                                                                ext_id = i_ext_id ) ).

  endmethod.

endclass.
```

### A log entry

```abap
final(log) = zcl_order_import_log_fcd=>logger( file_name ).

final(messages) = zcl_l4a_message_fty_fcd=>plain.

log->info( messages->from_charlike( i_free_text = `&1 orders from &2`
                                    i_replacements = value #( ( key = `&1`
                                                                val = |{ lines( orders ) }| )
                                                              ( key = `&2`
                                                                val = partner ) )
                                    i_type = 'I' ) ).
```

### An exception with all its causes

The factory with the stack prefix also logs the place in the code.

```abap
try.

  order->post( ).

catch cx_root into final(e) ##CATCH_ALL. "nothing gets lost here

  log->vital( zcl_l4a_message_fty_fcd=>with_stack_prefix->from_exception( i_exc = e
                                                                          i_levels = zif_l4a_message_fty=>chaining_level-all ) ).

endtry.
```

### Everything RAP had to say

RAP messages need no conversion.

```abap
log->notable( value #( for <r> in reported-Order
                       ( <r>-%msg ) ) ).
```

### Expensive details

With `debug` switched off, this costs next to nothing.

```abap
if log->is_debug_enabled( ).

  log->debug( messages->from_charlike( i_free_text = order->full_history( )
                                       i_type = 'I' ) ).

endif.
```

### A logger for tests

```abap
final(loggers) = zcl_l4a_logger_fty_fcd=>builder( )->transient( )->for_trace( )->build( ).
```

## Log levels

| Object | Subobject | External ID | Specificity | Logging level |
| --- | --- | --- | --- | --- |
| `*` | `*` | `*` | 0 | vital |
| `ZORDERS` | `*` | `*` | 1 | notable |
| `ZORDERS` | `IMPORT` | `*` | 2 | info |
| `ZORDERS` | `IMPORT` | `prices.csv` | 3 | trace |

The most specific entry wins, and its own level for the current user beats even that.
Without any entry, the level is `vital`.

## Dependencies

Pull these with [abapGit](https://abapgit.org) first, in this order:

1. [abap-message-component](https://github.com/whothefluff/abap-message-component)
2. [abap-messages](https://github.com/whothefluff/abap-messages)

The package has to be `ZL4A`, because the documentation in the repo belongs to that name.

After the pull:

1. Create the application log objects and subobjects for your own logs.
2. Make sure the service binding `ZUI_L4A_LOGGER_CONFIG_O4`
   is published.
3. Pull the Fiori app from [abap-logger-config-ui-bsp](https://github.com/whothefluff/abap-logger-config-ui-bsp)
   (S/4HANA on-premise or private cloud only),
   or use the preview of the binding.

On S/4HANA on-premise or private cloud,
[abap-logger-user-check](https://github.com/whothefluff/abap-logger-user-check) adds a check for the users.
