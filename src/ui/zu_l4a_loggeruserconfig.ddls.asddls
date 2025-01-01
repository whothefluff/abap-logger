@AbapCatalog.viewEnhancementCategory: [ #PROJECTION_LIST ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZI_L4A_LoggerUserConfig Projection'
@Metadata.allowExtensions
@Search.searchable
define view entity ZU_L4A_LoggerUserConfig
  as projection on ZI_L4A_LoggerUserConfig
  {
    key Up__Id,
    @Consumption.valueHelpDefinition: [ {
      entity: {
        element: 'UserID',
        name: 'ZU_L4A_UserVH'
      }
    } ]
    key UserName,
    @Consumption.valueHelpDefinition: [ {
      entity: {
        element: 'LogLevel',
        name: 'ZU_L4A_LogLevelVH'
      }
    } ]
    @ObjectModel.text.element: [ 'LoggingLevelDescription' ]
    LoggingLevel,
    _LogLevel._Texts.Description as LoggingLevelDescription: localized,
    CreatedBy,
    CreatedAt,
    LastChangedBy,
    LastChangedAt,
    _Up: redirected to parent ZU_L4A_LoggerConfig,
    _LogLevel: redirected to ZU_L4A_LogLevel
  }
