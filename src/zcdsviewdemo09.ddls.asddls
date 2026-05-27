@AbapCatalog.sqlViewName: 'ZCDSVIEWLFA1'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Extension with DDIC based CDS view'
@Metadata.ignorePropagatedAnnotations: true
define view zcdsviewdemo09 as select from lfa1
{
   key lfa1.lifnr,
       lfa1.name1,
       lfa1.bbsnr
}
