@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #MANDATORY
@EndUserText.label: 'User VH of Logger Configuration'
@Metadata.ignorePropagatedAnnotations
@Search.searchable
define view entity ZU_L4A_UserVH
  as select from I_BusinessUserBasic
  association of exact one to exact one I_BusinessUserBasic as _toBaseEntity
    on $projection.BusinessPartner = _toBaseEntity.BusinessPartner
  {
    @ObjectModel.text.element: [ 'PersonFullName' ]
    @Search: {
      defaultSearchElement,
      fuzzinessThreshold: 0.8,
      ranking: #HIGH
    }
    key UserID,
    @Search: {
      defaultSearchElement,
      fuzzinessThreshold: 0.8
    }
    @Semantics.text
    PersonFullName,
    @Consumption.hidden
    BusinessPartner,
    // only for the access control, which inherits the one of I_BusinessUserBasic
    _toBaseEntity
  }
