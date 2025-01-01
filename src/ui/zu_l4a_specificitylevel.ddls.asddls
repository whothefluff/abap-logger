@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Specificity Levels of Logger Config'
define root view entity ZU_L4A_SpecificityLevel
  provider contract transactional_query
  as projection on ZI_L4A_SpecificityLevel
  {
    @ObjectModel.text.element: [ 'Description' ]
    key SpecificityLevel,
    _Texts.Description: localized,
    _Texts: redirected to composition child ZU_L4A_SpecificityLevelT
  }
