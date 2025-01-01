@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Specificity Levels of Logger Config'
define root view entity ZI_L4A_SpecificityLevel
  provider contract transactional_interface
  as projection on ZR_L4A_SpecificityLevel
  {
    key SpecificityLevel,
    _Texts: redirected to composition child ZI_L4A_SpecificityLevelT
  }
