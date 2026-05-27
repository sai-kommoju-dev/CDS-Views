@AbapCatalog.viewEnhancementCategory: [#PROJECTION_LIST]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS view with Customer details'
@Metadata.ignorePropagatedAnnotations: true
define view entity zcdsviewdemo06 as select from kna1
{
  key kna1.kunnr,
      kna1.name1,
      kna1.ort01      
}
