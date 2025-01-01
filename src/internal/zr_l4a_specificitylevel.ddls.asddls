@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Specificity Levels of Logger Config'
@Metadata.ignorePropagatedAnnotations
/*+[hideWarning] { "IDS" : [ "KEY_CHECK" ]  } */
define root view entity ZR_L4A_SpecificityLevel
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE( p_domain_name: 'ZL4A_SPECIFICITY_LEVEL' )
  composition of exact one to many ZR_L4A_SpecificityLevelT as _Texts
  {
    @ObjectModel.text.association: '_Texts'
    key cast( value_low as zl4a_specificity_level ) as SpecificityLevel,
    _Texts
  }
