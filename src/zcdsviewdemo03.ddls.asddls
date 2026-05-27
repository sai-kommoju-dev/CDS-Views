@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS view with two tables Sales'
@Metadata.ignorePropagatedAnnotations: true
define view entity zcdsviewdemo03
  as select from vbak as a
    inner join   vbap as b on a.vbeln = b.vbeln
{
  key a.vbeln,
      a.erdat,
      a.vkorg,
      b.posnr,
      b.matnr --material
}
