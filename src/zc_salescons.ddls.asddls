@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption CDS view'
@Metadata.ignorePropagatedAnnotations: true
@VDM.viewType:#CONSUMPTION
define view entity ZC_Salescons as select from ZI_SalesComp
{
    key SOno,
    SalesOrg,
    DistrChannel,
    Division,
    /* Associations */
    _item
}
