@AbapCatalog.viewEnhancementCategory: [ #PROJECTION_LIST ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BAL Logger Configuration'
@Search.searchable
define root view entity ZI_L4A_LoggerConfig
  provider contract transactional_interface
  as projection on ZR_L4A_LoggerConfig
  {
    key Id,
    Object,
    SubObject,
    ExternalId,
    SpecificityLevel,
    LoggingLevel,
    LocalCreatedBy,
    LocalCreatedAt,
    LocalLastChangedBy,
    LocalLastChangedAt,
    TotalLastChangedAt,
    _UserConfigurations: redirected to composition child ZI_L4A_LoggerUserConfig,
    _Specificity: redirected to ZI_L4A_SpecificityLevel,
    _LogLevel: redirected to ZI_L4A_LogLevel
  }
