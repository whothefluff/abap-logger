@AbapCatalog.viewEnhancementCategory: [ #PROJECTION_LIST ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Logger Configuration Draft'
define view entity ZP_L4A_LoggerConfigD
  as select from zl4a_logger_cfgd
  {
    key id as Id,
    object as Object,
    subobject as SubObject,
    externalid as ExternalId,
    specificitylevel as SpecificityLevel,
    logginglevel as LoggingLevel,
    localcreatedby as LocalCreatedBy,
    localcreatedat as LocalCreatedAt,
    locallastchangedby as LocalLastChangedBy,
    locallastchangedat as LocalLastChangedAt,
    totallastchangedat as TotalLastChangedAt,
    draftentitycreationdatetime as DraftEntityCreationDateTime,
    draftentitylastchangedatetime as DraftEntityLastChangeDateTime,
    draftadministrativedatauuid as DraftAdministrativeDataUUID,
    draftentityoperationcode as DraftEntityOperationCode,
    hasactiveentity as HasActiveEntity,
    draftfieldchanges as DraftFieldChanges
  }
