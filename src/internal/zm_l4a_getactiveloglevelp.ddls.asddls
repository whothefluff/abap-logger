@EndUserText.label: 'Get Active Log Level Parameters'
define abstract entity ZM_L4A_GetActiveLogLevelP
  {
    Object : balobj_d;
    SubObject : balsubobj;
    ExternalId : abap.char(100);
    UserName : zl4a_user;
  }
