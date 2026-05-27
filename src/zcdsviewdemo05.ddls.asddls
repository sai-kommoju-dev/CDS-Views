@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Nested CDS views'
@Metadata.ignorePropagatedAnnotations: true
define view entity zcdsviewdemo05 as select from zcdsviewdemo03
as a inner join makt as b 
on a.matnr = b.matnr
{
   a.vbeln,
   a.posnr,
   a.matnr,
   b.maktx 
}
where b.spras = $session.system_language
