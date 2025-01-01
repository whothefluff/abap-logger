@AbapCatalog.viewEnhancementCategory: [ #PROJECTION_LIST ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection for ZI_L4A_LoggerConfig'
@Metadata.allowExtensions
@Search.searchable
define root view entity ZU_L4A_LoggerConfig
  provider contract transactional_query
  as projection on ZI_L4A_LoggerConfig
  {
    key Id,
    Object,
    SubObject,
    ExternalId,
    @Consumption.valueHelpDefinition: [ {
      entity: {
        element: 'SpecificityLevel',
        name: 'ZU_L4A_SpecificityLevelVH'
      }
    } ]
    @ObjectModel.text.element: [ 'SpecificityLevelDescription' ]
    SpecificityLevel,
    _Specificity._Texts.Description as SpecificityLevelDescription: localized,
    @Consumption.valueHelpDefinition: [ {
      entity: {
        element: 'LogLevel',
        name: 'ZU_L4A_LogLevelVH'
      }
    } ]
    @ObjectModel.text.element: [ 'LoggingLevelDescription' ]
    LoggingLevel,
    _LogLevel._Texts.Description as LoggingLevelDescription: localized,
    LocalCreatedBy,
    LocalCreatedAt,
    LocalLastChangedBy,
    LocalLastChangedAt,
    TotalLastChangedAt,
    @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_V_L4A_LOGGER_CONFIG'
    virtual HideHeaderId : abap_boolean,
    @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_V_L4A_LOGGER_CONFIG'
    virtual HideSectionId : abap_boolean,
    _UserConfigurations: redirected to composition child ZU_L4A_LoggerUserConfig,
    _Specificity: redirected to ZU_L4A_SpecificityLevel,
    _LogLevel: redirected to ZU_L4A_LogLevel
  }
