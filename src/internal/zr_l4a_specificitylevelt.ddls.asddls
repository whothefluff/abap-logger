@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Specificity Level Texts of Logger Config'
@Metadata.ignorePropagatedAnnotations
/*+[hideWarning] { "IDS" : [ "KEY_CHECK" ]  } */
define view entity ZR_L4A_SpecificityLevelT
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZL4A_SPECIFICITY_LEVEL' )
  association of many to one I_Language as _Language
    on $projection.Language = _Language.Language
  association to parent ZR_L4A_SpecificityLevel as _Up
    on $projection.SpecificityLevel = _Up.SpecificityLevel
  {
    @Semantics.language
    key cast( language as spras preserving type ) as Language,
    key cast( value_low as zl4a_specificity_level ) as SpecificityLevel,
    @Semantics.text
    text as Description,
    _Language,
    _Up
  }
