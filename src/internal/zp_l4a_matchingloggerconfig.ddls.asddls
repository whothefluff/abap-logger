@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Logger Configurations Matching a Log'
// One row per specificity level that matches; the most specific one is the active one
define view entity ZP_L4A_MatchingLoggerConfig
  with parameters
    Object : abap.char(20),
    SubObject : abap.char(20),
    ExternalId : abap.char(100)
  as select from ZR_L4A_LoggerConfig
  {
    key Id,
    LoggingLevel,
    SpecificityLevel
  }
  where ( Object = $parameters.Object
          and SubObject = $parameters.SubObject
          and ExternalId = $parameters.ExternalId
          and SpecificityLevel = 3 )
    or ( Object = $parameters.Object
         and SubObject = $parameters.SubObject
         and ExternalId = '*'
         and SpecificityLevel = 2 )
    or ( Object = $parameters.Object
         and SubObject = '*'
         and ExternalId = '*'
         and SpecificityLevel = 1 )
    or ( Object = '*'
         and SubObject = '*'
         and ExternalId = '*'
         and SpecificityLevel = 0 )
