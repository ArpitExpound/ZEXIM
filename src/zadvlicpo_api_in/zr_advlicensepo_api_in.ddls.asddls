@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface Root View for Mapping With PO'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_ADVLICENSEPO_API_IN
  as select from ZI_ADVLICENSEPO_API_IN

{
  key       Purchaseorder,
  key       Purchaseorderitem,
  key       Headid,
  key       Itemid_adv,
  key       Itemid_coo,
  key       Itemid_epcg,
  key       Itemid_igcr,
  key       Itemid_rodtep,


            Material,
            Orderquantityunit,
            @Semantics.quantity.unitOfMeasure: 'Orderquantityunit'
            Orderquantity,
            Documentcurrency,
            @Semantics.amount.currencyCode: 'Documentcurrency'
            Poamtinr,
            @Semantics.amount.currencyCode: 'Documentcurrency'
            Poamtusd,
            Refpo,
            Status,
//            Itemid_adv,
            Purchaseorder_adv,
            Purchaseorderitem_adv,
            Material_adv,
            Headid_adv,
            Invunit_adv,
            @Semantics.quantity.unitOfMeasure: 'Invunit_adv'
            Invqty_adv,
            Invcurr_adv,
            @Semantics.amount.currencyCode: 'Invcurr_adv'
            Invamt_adv,
            AdvNo_adv,
            Advunit_adv,
            @Semantics.quantity.unitOfMeasure: 'Advunit_adv'
            Advqty_adv,
            Advcurr_adv,
            @Semantics.amount.currencyCode: 'Advcurr_adv'
            Advamt_adv,
            AdvcurrUsd_adv,
            @Semantics.amount.currencyCode: 'AdvcurrUsd_adv'
            AdvamtUsd_adv,
//            Itemid_coo,
            Purchaseorder_coo,
            Purchaseorderitem_coo,
            Material_coo,
            Headid_coo,
            Invunit_coo,
            @Semantics.quantity.unitOfMeasure: 'Invunit_coo'
            Invqty_coo,
            Invcurr_coo,
            @Semantics.amount.currencyCode: 'Invcurr_coo'
            Invamt_coo,
            AdvNo_coo,
            Advunit_coo,
            @Semantics.quantity.unitOfMeasure: 'Advunit_coo'
            Advqty_coo,
            Advcurr_coo,
            @Semantics.amount.currencyCode: 'Advcurr_coo'
            Advamt_coo,
//            Itemid_epcg,
            Purchaseorder_epcg,
            Purchaseorderitem_epcg,
            Material_epcg,
            Headid_epcg,
            Invunit_epcg,
            @Semantics.quantity.unitOfMeasure: 'Invunit_epcg'
            Invqty_epcg,
            Invcurr_epcg,
            @Semantics.amount.currencyCode: 'Invcurr_epcg'
            Invamt_epcg,
            AdvNo_epcg,
            Advunit_epcg,
            @Semantics.quantity.unitOfMeasure: 'Advunit_epcg'
            Advqty_epcg,
            Advcurr_epcg,
            @Semantics.amount.currencyCode: 'Advcurr_epcg'
            Advamt_epcg,
//            Itemid_igcr,
            Purchaseorder_igcr,
            Purchaseorderitem_igcr,
            Material_igcr,
            Headid_igcr,
            Invunit_igcr,
            @Semantics.quantity.unitOfMeasure: 'Invunit_igcr'
            Invqty_igcr,
            Invcurr_igcr,
            @Semantics.amount.currencyCode: 'Invcurr_igcr'
            Invamt_igcr,
            AdvNo_igcr,
            Advunit_igcr,
            @Semantics.quantity.unitOfMeasure: 'Advunit_igcr'
            Advqty_igcr,
            Advcurr_igcr,
            @Semantics.amount.currencyCode: 'Advcurr_igcr'
            Advamt_igcr,
//            Itemid_rodtep,
            Purchaseorder_rodtep,
            Purchaseorderitem_rodtep,
            Material_rodtep,
            Headid_rodtep,
            Invunit_rodtep,
            @Semantics.quantity.unitOfMeasure: 'Invunit_rodtep'
            Invqty_rodtep,
            Invcurr_rodtep,
            @Semantics.amount.currencyCode: 'Invcurr_rodtep'
            Invamt_rodtep,
            AdvNo_rodtep,
            Advunit_rodtep,
            @Semantics.quantity.unitOfMeasure: 'Advunit_rodtep'
            Advqty_rodtep,
            Advcurr_rodtep,
            @Semantics.amount.currencyCode: 'Advcurr_rodtep'
            Advamt_rodtep

}
