@AbapCatalog.viewEnhancementCategory: [ #PROJECTION_LIST ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: '##GENERATED BAL Logger Configuration'
@ObjectModel: {
  representativeKey: 'Id',
  semanticKey: [ 'Object', 'SubObject', 'ExternalId' ]
}
@Search.searchable
define root view entity ZR_L4A_LoggerConfig
  as select from zl4a_logger_cfg
  composition of exact one to many ZR_L4A_LoggerUserConfig as _UserConfigurations
  association of exact one to exact one ZR_L4A_SpecificityLevel as _Specificity
    on $projection.SpecificityLevel = _Specificity.SpecificityLevel
  association of exact one to exact one ZR_L4A_LogLevel as _LogLevel
    on $projection.LoggingLevel = _LogLevel.LogLevel
  {
    key id as Id,
    @Search: {
      defaultSearchElement,
      fuzzinessThreshold: 1,
      ranking: #HIGH
    }
    object as Object,
    @Search: {
      defaultSearchElement,
      fuzzinessThreshold: 0.9,
      ranking: #MEDIUM
    }
    sub_object as SubObject,
    @Search: {
      defaultSearchElement,
      fuzzinessThreshold: 0.8,
      ranking: #LOW
    }
    external_id as ExternalId,
    specificity_level as SpecificityLevel,
    logging_level as LoggingLevel,
    @Semantics.user.createdBy
    local_created_by as LocalCreatedBy,
    @Semantics.systemDateTime.createdAt
    local_created_at as LocalCreatedAt,
    @Semantics.user.localInstanceLastChangedBy
    local_last_changed_by as LocalLastChangedBy,
    @Semantics.systemDateTime.localInstanceLastChangedAt
    local_last_changed_at as LocalLastChangedAt,
    @Semantics.systemDateTime.lastChangedAt
    total_last_changed_at as TotalLastChangedAt,
    _UserConfigurations,
    _Specificity,
    _LogLevel
  }
