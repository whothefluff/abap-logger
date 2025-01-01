@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Log Levels of Logger Config'
@Metadata.ignorePropagatedAnnotations
/*+[hideWarning] { "IDS" : [ "KEY_CHECK" ]  } */
define root view entity ZR_L4A_LogLevel
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE( p_domain_name: 'ZL4A_LOG_LEVEL' )
  composition of exact one to many ZR_L4A_LogLevelT as _Texts
  {
    @ObjectModel.text.association: '_Texts'
    key cast( value_low as zl4a_log_level ) as LogLevel,
    _Texts
  }
