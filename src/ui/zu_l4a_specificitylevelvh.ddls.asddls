@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Specificity Level VH of Logger Config'
@ObjectModel.resultSet.sizeCategory: #XS
@Search.searchable
define view entity ZU_L4A_SpecificityLevelVH
  as select from ZR_L4A_SpecificityLevel
  {
    @ObjectModel.text: {
      // the inherited association isn't part of this view
      association: null,
      element: [ 'Description' ]
    }
    key SpecificityLevel,
    @Search: {
      defaultSearchElement,
      fuzzinessThreshold: 0.8
    }
    @Semantics.text
    _Texts[ to one: Language = $session.system_language ].Description
  }
