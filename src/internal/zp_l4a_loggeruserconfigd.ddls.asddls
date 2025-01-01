@AbapCatalog.viewEnhancementCategory: [ #PROJECTION_LIST ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Logger User Configuration Draft'
define view entity ZP_L4A_LoggerUserConfigD
  as select from zl4a_user_cfgd
  {
    key up__id as Up__Id,
    key username as UserName,
    logginglevel as LoggingLevel,
    createdby as CreatedBy,
    createdat as CreatedAt,
    lastchangedby as LastChangedBy,
    lastchangedat as LastChangedAt,
    draftentitycreationdatetime as DraftEntityCreationDateTime,
    draftentitylastchangedatetime as DraftEntityLastChangeDateTime,
    draftadministrativedatauuid as DraftAdministrativeDataUUID,
    draftentityoperationcode as DraftEntityOperationCode,
    hasactiveentity as HasActiveEntity,
    draftfieldchanges as DraftFieldChanges
  }
