@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface Root View for License Mapping'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_ADVLIVINV_API_IN
  as select from ZI_ADVLIVINV_API_IN

{
  key        InvoiceNo,
  key        InvoiceItem,
  key        Headid,
  key        Itemid_adv,
  key        Itemid_coo,
  key        Itemid_ddb,
  key        Itemid_epcg,
  key        Itemid_rodtep,


             //      Headid,
             Orderquantityunit,
             @Semantics.quantity.unitOfMeasure: 'Orderquantityunit'
             Orderquantity,
             Documentcurrency,
             @Semantics.amount.currencyCode: 'Documentcurrency'
             Invamtinr,
             Invamtinrcurrency,
             @Semantics.amount.currencyCode: 'Invamtinrcurrency'
             Invamtusd,
             Shippingbillno,
             Status,
             Status1,
             //      Itemid_adv,
             InvoiceNo_adv,
             InvoiceItem_adv,
             Headid_adv,
             Matnr_adv,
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
             Invcurrfc_adv,
             @Semantics.amount.currencyCode: 'Invcurrfc_adv'
             Invamtfc_adv,
             //             Itemid_coo,
             InvoiceNo_coo,
             InvoiceItem_coo,
             Headid_coo,
             Matnr_coo,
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
             //             Itemid_ddb,
             InvoiceNo_ddb,
             InvoiceItem_ddb,
             Headid_ddb,
             Invunit_ddb,
             Matnr_ddb,
             @Semantics.quantity.unitOfMeasure: 'Invunit_ddb'
             Invqty_ddb,
             Invcurr_ddb,
             @Semantics.amount.currencyCode: 'Invcurr_ddb'
             Invamt_ddb,
             AdvNo_ddb,
             Advunit_ddb,
             @Semantics.quantity.unitOfMeasure: 'Advunit_ddb'
             Advqty_ddb,
             Advcurr_ddb,
             @Semantics.amount.currencyCode: 'Advcurr_ddb'
             Advamt_ddb,
             //             Itemid_epcg,
             InvoiceNo_epcg,
             InvoiceItem_epcg,
             Headid_epcg,
             Matnr_epcg,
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
             Invcurrfc_epcg,
             @Semantics.amount.currencyCode: 'Invcurrfc_epcg'
             Invamtfc_epcg,
             //             Itemid_rodtep,
             InvoiceNo_rodtep,
             InvoiceItem_rodtep,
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
