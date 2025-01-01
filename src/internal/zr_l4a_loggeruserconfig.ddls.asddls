@AbapCatalog.viewEnhancementCategory: [ #PROJECTION_LIST ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: '##GENERATED BAL Logger User Config'
@ObjectModel: {
  representativeKey: 'UserName',
  semanticKey: [ 'Up__Id', 'UserName' ]
}
@Search.searchable
define view entity ZR_L4A_LoggerUserConfig
  as select from zl4a_user_cfg
  association to parent ZR_L4A_LoggerConfig as _Up
    on $projection.Up__Id = _Up.Id
  association of exact one to exact one ZR_L4A_LogLevel as _LogLevel
    on $projection.LoggingLevel = _LogLevel.LogLevel
  {
    key up__id as Up__Id,
    @Search: {
      defaultSearchElement,
      fuzzinessThreshold: 0.9,
      ranking: #HIGH
    }
    key user_name as UserName,
    logging_level as LoggingLevel,
    @Semantics.user.createdBy
    created_by as CreatedBy,
    @Semantics.systemDateTime.createdAt
    created_at as CreatedAt,
    @Semantics.user.localInstanceLastChangedBy
    last_changed_by as LastChangedBy,
    @Semantics.systemDateTime.localInstanceLastChangedAt
    last_changed_at as LastChangedAt,
    _Up,
    _LogLevel
  }
