@AbapCatalog.sqlViewName: 'ZCDSSALES'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'DDIC based CDS View'
@Metadata.ignorePropagatedAnnotations: true
define view zcdsviewdemo02 as select from vbak
{
  key  vbak.vbeln,
    vbak.erdat,
    vbak.vkorg
}
