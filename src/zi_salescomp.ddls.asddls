@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Composite CDS view'
@Metadata.ignorePropagatedAnnotations: true
@VDM.viewType: #COMPOSITE
define view entity ZI_SalesComp as select from ZI_Salesheaditems
{
     key SOno,
     SalesOrg,
     DistrChannel,
     Division,
     /* Associations */
     _item
}
