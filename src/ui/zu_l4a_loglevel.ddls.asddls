@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Log Levels of Logger Config'
define root view entity ZU_L4A_LogLevel
  provider contract transactional_query
  as projection on ZI_L4A_LogLevel
  {
    @ObjectModel.text.element: [ 'Description' ]
    key LogLevel,
    _Texts.Description: localized,
    _Texts: redirected to composition child ZU_L4A_LogLevelT
  }
