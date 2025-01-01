@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Specificity Level Texts of Logger Config'
define view entity ZI_L4A_SpecificityLevelT
  as projection on ZR_L4A_SpecificityLevelT
  {
    key Language,
    key SpecificityLevel,
    Description,
    _Language,
    _Up: redirected to parent ZI_L4A_SpecificityLevel
  }
