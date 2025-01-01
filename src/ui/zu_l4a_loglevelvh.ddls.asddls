@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Log Level VH of Logger Configuration'
@ObjectModel.resultSet.sizeCategory: #XS
@Search.searchable
define view entity ZU_L4A_LogLevelVH
  as select from ZR_L4A_LogLevel
  {
    @ObjectModel.text: {
      // the inherited association isn't part of this view
      association: null,
      element: [ 'Description' ]
    }
    key LogLevel,
    @Search: {
      defaultSearchElement,
      fuzzinessThreshold: 0.8
    }
    @Semantics.text
    _Texts[ to one: Language = $session.system_language ].Description
  }
