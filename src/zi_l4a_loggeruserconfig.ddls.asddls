@AbapCatalog.viewEnhancementCategory: [ #PROJECTION_LIST ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BAL Logger User Configuration'
@Search.searchable
define view entity ZI_L4A_LoggerUserConfig
  as projection on ZR_L4A_LoggerUserConfig
  {
    key Up__Id,
    key UserName,
    LoggingLevel,
    CreatedBy,
    CreatedAt,
    LastChangedBy,
    LastChangedAt,
    _Up: redirected to parent ZI_L4A_LoggerConfig,
    _LogLevel: redirected to ZI_L4A_LogLevel
  }
