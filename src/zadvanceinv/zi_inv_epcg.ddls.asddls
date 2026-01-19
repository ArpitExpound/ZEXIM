@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'EPCG Projection View'
@Metadata.allowExtensions: true
define view entity zi_inv_epcg
  as projection on ZR_INV_EPCG
{
  key Itemid,
  key invoiceno   as InvoiceNo,
  key invoiceitem as InvoiceItem,
      Headid,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasureStdVH', element: 'UnitOfMeasure' } }]
      @EndUserText.label: 'Invoice Unit'
      Invunit,

      @EndUserText.label: 'EPCG Material'
      Matnr1,

      @Semantics.quantity.unitOfMeasure : 'invunit'
      @EndUserText.label: 'Invoice Quantity'
      Invqty,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Invoice Currency'
      Invcurr,
      @Semantics.amount.currencyCode : 'invcurr'
      @EndUserText.label: 'Invoice Amount'
      Invamt,
      @EndUserText.label: 'EPCG Licence No'
      //    @Consumption.valueHelpDefinition: [{ entity: { name:'ZC_INVEPCG_SH', element: 'Advno'  } }]
      //      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZC_INVEPCG_SH', element: 'Advno' },
      //          additionalBinding: [
      //          { localElement: 'Matnr',      element: 'Matnr'},
      //          { localElement: 'Advunit',    element: 'ibaseunit'},
      //          { localElement: 'Advqty',     element: 'iquatity'},
      //          { localElement: 'Advamt',     element: 'ImpinrAmount'},
      //          { localElement: 'Advcurr',    element: 'ImpinrCurr'},
      //          { localElement: 'InvCurrFc',  element: 'ImpCurr'},
      //          { localElement: 'InvAmtfc',   element: 'ImpAmount'}
      //          ] } ]
      @Consumption.valueHelpDefinition: [{ entity: { name:'ZC_INVEPCG_SH', element: 'Advno'  },
                 additionalBinding: [
                { localElement: 'Matnr1',      element: 'Matnr'}
       ] }]
      AdvNo,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasureStdVH', element: 'UnitOfMeasure' } }]
      @EndUserText.label: 'Unit'
      @UI.hidden: true
      Advunit,
      @Semantics.quantity.unitOfMeasure : 'advunit'
      @EndUserText.label: 'Quantity'
      @UI.hidden: true
      Advqty,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Advance License Currency'
      Advcurr,
      @Semantics.amount.currencyCode : 'advcurr'
      @EndUserText.label: 'FC FOB Amount'
      Advamt,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'EPCG FC Currency'
      InvCurrFc,
      @Semantics.amount.currencyCode : 'InvCurrFc'
      @EndUserText.label: 'EPCG License Debit FC Amount'
      InvAmtfc,
      @Semantics.amount.currencyCode : 'invamt_inrc'
      @EndUserText.label: 'EPCG License Debit INR Amount'
      invamt_inr,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'EPCG INR Currency'
      invamt_inrc,
      /* Associations */
      _ADV_HEAD : redirected to parent zi_advlicinv_head
}
