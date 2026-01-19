@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Mapping With Invoice'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_ADVLIVINV_API_IN
  as select from ztt_advinv_head as _head
  association [0..*] to ztt_inv_adv    as _adv    on  _adv.invoice_no   = _head.invoice_no
                                                  and _adv.invoice_item = _head.invoice_item

  association [0..*] to ztt_inv_coo    as _coo    on  _coo.invoice_no   = _head.invoice_no
                                                  and _coo.invoice_item = _head.invoice_item

  association [0..*] to ztt_inv_ddb    as _ddb    on  _ddb.invoice_no   = _head.invoice_no
                                                  and _ddb.invoice_item = _head.invoice_item

  association [0..*] to ztt_inv_epcg   as _epcg   on  _epcg.invoice_no   = _head.invoice_no
                                                  and _epcg.invoice_item = _head.invoice_item

  association [0..*] to ztt_inv_rodtep as _rodtep on  _rodtep.invoice_no   = _head.invoice_no
                                                  and _rodtep.invoice_item = _head.invoice_item

{

  key       _head.invoice_no        as InvoiceNo,
  key       _head.invoice_item      as InvoiceItem,

  key       _head.headid            as Headid,
  key       _adv.itemid             as Itemid_adv,
  key       _coo.itemid             as Itemid_coo,
  key       _ddb.itemid             as Itemid_ddb,
  key       _epcg.itemid            as Itemid_epcg,
  key       _rodtep.itemid          as Itemid_rodtep,

            _head.orderquantityunit as Orderquantityunit,
            @Semantics.quantity.unitOfMeasure: 'Orderquantityunit'
            _head.orderquantity     as Orderquantity,
            _head.documentcurrency  as Documentcurrency,
            @Semantics.amount.currencyCode: 'Documentcurrency'
            _head.invamtinr         as Invamtinr,
            _head.invamtinrcurrency as Invamtinrcurrency,
            @Semantics.amount.currencyCode: 'Invamtinrcurrency'
            _head.invamtusd         as Invamtusd,
            _head.shippingbillno    as Shippingbillno,
            _head.status            as Status,
            _head.status1           as Status1,


            _adv.invoice_no         as InvoiceNo_adv,
            _adv.invoice_item       as InvoiceItem_adv,
            _adv.headid             as Headid_adv,
            _adv.matnr              as Matnr_adv,
            _adv.invunit            as Invunit_adv,
            @Semantics.quantity.unitOfMeasure: 'Invunit_adv'
            _adv.invqty             as Invqty_adv,
            _adv.invcurr            as Invcurr_adv,
            @Semantics.amount.currencyCode: 'Invcurr_adv'
            _adv.invamt             as Invamt_adv,
            _adv.adv_no             as AdvNo_adv,
            _adv.advunit            as Advunit_adv,
            @Semantics.quantity.unitOfMeasure: 'Advunit_adv'
            _adv.advqty             as Advqty_adv,
            _adv.advcurr            as Advcurr_adv,
            @Semantics.amount.currencyCode: 'Advcurr_adv'
            _adv.advamt             as Advamt_adv,
            _adv.invcurrfc          as Invcurrfc_adv,
            @Semantics.amount.currencyCode: 'Invcurrfc_adv'
            _adv.invamtfc           as Invamtfc_adv,


            _coo.invoice_no         as InvoiceNo_coo,
            _coo.invoice_item       as InvoiceItem_coo,
            _coo.headid             as Headid_coo,
            _coo.matnr              as Matnr_coo,
            _coo.invunit            as Invunit_coo,
            @Semantics.quantity.unitOfMeasure: 'Invunit_coo'
            _coo.invqty             as Invqty_coo,
            _coo.invcurr            as Invcurr_coo,
            @Semantics.amount.currencyCode: 'Invcurr_coo'
            _coo.invamt             as Invamt_coo,
            _coo.adv_no             as AdvNo_coo,
            _coo.advunit            as Advunit_coo,
            @Semantics.quantity.unitOfMeasure: 'Advunit_coo'
            _coo.advqty             as Advqty_coo,
            _coo.advcurr            as Advcurr_coo,
            @Semantics.amount.currencyCode: 'Advcurr_coo'
            _coo.advamt             as Advamt_coo,


            _ddb.invoice_no         as InvoiceNo_ddb,
            _ddb.invoice_item       as InvoiceItem_ddb,
            _ddb.headid             as Headid_ddb,
            _ddb.invunit            as Invunit_ddb,
            _ddb.matnr              as Matnr_ddb,
            @Semantics.quantity.unitOfMeasure: 'Invunit_ddb'
            _ddb.invqty             as Invqty_ddb,
            _ddb.invcurr            as Invcurr_ddb,
            @Semantics.amount.currencyCode: 'Invcurr_ddb'
            _ddb.invamt             as Invamt_ddb,
            _ddb.adv_no             as AdvNo_ddb,
            _ddb.advunit            as Advunit_ddb,
            @Semantics.quantity.unitOfMeasure: 'Advunit_ddb'
            _ddb.advqty             as Advqty_ddb,
            _ddb.advcurr            as Advcurr_ddb,
            @Semantics.amount.currencyCode: 'Advcurr_ddb'
            _ddb.advamt             as Advamt_ddb,


            _epcg.invoice_no        as InvoiceNo_epcg,
            _epcg.invoice_item      as InvoiceItem_epcg,
            _epcg.headid            as Headid_epcg,
            _epcg.matnr             as Matnr_epcg,
            _epcg.invunit           as Invunit_epcg,
            @Semantics.quantity.unitOfMeasure: 'Invunit_epcg'
            _epcg.invqty            as Invqty_epcg,
            _epcg.invcurr           as Invcurr_epcg,
            @Semantics.amount.currencyCode: 'Invcurr_epcg'
            _epcg.invamt            as Invamt_epcg,
            _epcg.adv_no            as AdvNo_epcg,
            _epcg.advunit           as Advunit_epcg,
            @Semantics.quantity.unitOfMeasure: 'Advunit_epcg'
            _epcg.advqty            as Advqty_epcg,
            _epcg.advcurr           as Advcurr_epcg,
            @Semantics.amount.currencyCode: 'Advcurr_epcg'
            _epcg.advamt            as Advamt_epcg,
            _epcg.invcurrfc         as Invcurrfc_epcg,
            @Semantics.amount.currencyCode: 'Invcurrfc_epcg'
            _epcg.invamtfc          as Invamtfc_epcg,


            _rodtep.invoice_no      as InvoiceNo_rodtep,
            _rodtep.invoice_item    as InvoiceItem_rodtep,
            _rodtep.headid          as Headid_rodtep,
            _rodtep.invunit         as Invunit_rodtep,
            @Semantics.quantity.unitOfMeasure: 'Invunit_rodtep'
            _rodtep.invqty          as Invqty_rodtep,
            _rodtep.invcurr         as Invcurr_rodtep,
            @Semantics.amount.currencyCode: 'Invcurr_rodtep'
            _rodtep.invamt          as Invamt_rodtep,
            _rodtep.adv_no          as AdvNo_rodtep,
            _rodtep.advunit         as Advunit_rodtep,
            @Semantics.quantity.unitOfMeasure: 'Advunit_rodtep'
            _rodtep.advqty          as Advqty_rodtep,
            _rodtep.advcurr         as Advcurr_rodtep,
            @Semantics.amount.currencyCode: 'Advcurr_rodtep'
            _rodtep.advamt          as Advamt_rodtep


}
