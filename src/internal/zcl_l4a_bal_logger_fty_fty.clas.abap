"! <p class="shorttext synchronized" lang="EN">XCO Logger Factory of Factories</p>
"!
"! This class is exclusively to abstract static calls
class zcl_l4a_bal_logger_fty_fty definition
                                 public
                                 create public.

  public section.

    types t_logger_factory type ref to if_xco_cp_bal_log_factory.

    class-methods class_constructor.

    methods database_f
              returning
                value(r_val) type zcl_l4a_bal_logger_fty_fty=>t_logger_factory.

    methods memory_f
              returning
                value(r_val) type zcl_l4a_bal_logger_fty_fty=>t_logger_factory.

  protected section.

    class-data _database_f type zcl_l4a_bal_logger_fty_fty=>t_logger_factory.

    class-data _memory_f type zcl_l4a_bal_logger_fty_fty=>t_logger_factory.

endclass.
class zcl_l4a_bal_logger_fty_fty implementation.

  method class_constructor.

    _database_f = xco_cp_bal=>for->database( )->log.

    _memory_f = xco_cp_bal=>for->memory( )->log.

  endmethod.
  method database_f.

    return _database_f.

  endmethod.
  method memory_f.

    return _memory_f.

  endmethod.

endclass.
