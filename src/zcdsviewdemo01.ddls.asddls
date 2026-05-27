@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Basic CDS view using single data source'
@Metadata.ignorePropagatedAnnotations: true
define view entity zcdsviewdemo01
  as select from vbak as a
{
  key  a.vbeln,
       a.erdat,
       a.vkorg,
       a.auart
}
