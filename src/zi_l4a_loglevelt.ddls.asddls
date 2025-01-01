@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Log Level Texts of Logger Config'
define view entity ZI_L4A_LogLevelT
  as projection on ZR_L4A_LogLevelT
  {
    key Language,
    key LogLevel,
    Description,
    _Language,
    _Up: redirected to parent ZI_L4A_LogLevel
  }
