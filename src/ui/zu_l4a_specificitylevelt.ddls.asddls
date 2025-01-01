@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Specificity Level Texts of Logger Config'
define view entity ZU_L4A_SpecificityLevelT
  as projection on ZI_L4A_SpecificityLevelT
  {
    key Language,
    key SpecificityLevel,
    Description,
    _Language,
    _Up: redirected to parent ZU_L4A_SpecificityLevel
  }
