@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Log Level Texts of Logger Config'
@Metadata.ignorePropagatedAnnotations
/*+[hideWarning] { "IDS" : [ "KEY_CHECK" ]  } */
define view entity ZR_L4A_LogLevelT
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZL4A_LOG_LEVEL' )
  association of many to one I_Language as _Language
    on $projection.Language = _Language.Language
  association to parent ZR_L4A_LogLevel as _Up
    on $projection.LogLevel = _Up.LogLevel
  {
    @Semantics.language
    key cast( language as spras preserving type ) as Language,
    key cast( value_low as zl4a_log_level ) as LogLevel,
    @Semantics.text
    text as Description,
    _Language,
    _Up
  }
