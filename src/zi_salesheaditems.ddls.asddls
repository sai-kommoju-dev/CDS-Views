@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Basic CDS view of Sales order'
@Metadata.ignorePropagatedAnnotations: true
@VDM.viewType: #BASIC
define view entity ZI_Salesheaditems as select from zsoheader
association[1..*] to zsoitem as _item
on $projection.SOno = _item.vbeln
{
   key vbeln as SOno,
   vkorg as SalesOrg,
   vtweg as DistrChannel,
   spart as Division,
   _item 
}
