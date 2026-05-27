@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS view entity with parameters'
@Metadata.ignorePropagatedAnnotations: true
define view entity zcdsviewdemo04
  with parameters
    p_vbeln : vbeln_va
  as select from vbak
{
  key vbak.vbeln,
      vbak.erdat,
      vbak.vkorg
}
where vbeln = $parameters.p_vbeln
