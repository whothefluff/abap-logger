@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Log Levels of Logger Config'
define root view entity ZI_L4A_LogLevel
  provider contract transactional_interface
  as projection on ZR_L4A_LogLevel
  {
    key LogLevel,
    _Texts: redirected to composition child ZI_L4A_LogLevelT
  }
