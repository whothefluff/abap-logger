@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Log Level Texts of Logger Config'
define view entity ZU_L4A_LogLevelT
  as projection on ZI_L4A_LogLevelT
  {
    key Language,
    key LogLevel,
    Description,
    _Language,
    _Up: redirected to parent ZU_L4A_LogLevel
  }
