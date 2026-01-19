@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'TEST'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZADVTEST
  as select from    ztt_advlic_head
    left outer join I_Supplier on I_Supplier.Supplier = ztt_advlic_head.manf_name
{
  key ztt_advlic_head.headid    as Headid,
      ztt_advlic_head.zcategory as Zcategory,
      ztt_advlic_head.manf_name as ManfName,
      I_Supplier.Supplier,
      I_Supplier.SupplierFullName
      
}
