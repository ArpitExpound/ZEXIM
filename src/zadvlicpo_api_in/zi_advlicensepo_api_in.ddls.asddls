@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface  View for ADV Mapping with PO'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_ADVLICENSEPO_API_IN
  as select from ztt_advpo_head as _head
  association [0..*] to ztt_advpo_adc as _adv    on  _adv.purchaseorder     = _head.purchaseorder
                                                 and _adv.purchaseorderitem = _head.purchaseorderitem
  association [0..*] to ztt_coo       as _coo    on  _coo.purchaseorder     = _head.purchaseorder
                                                 and _coo.purchaseorderitem = _head.purchaseorderitem
  association [0..*] to ztt_epcg      as _epcg   on  _epcg.purchaseorder     = _head.purchaseorder
                                                 and _epcg.purchaseorderitem = _head.purchaseorderitem
  association [0..*] to ztt_igcr_bond as _igcr   on  _igcr.purchaseorder     = _igcr.purchaseorder
                                                 and _igcr.purchaseorderitem = _head.purchaseorderitem
  association [0..*] to ztt_rodtep    as _rodtep on  _rodtep.purchaseorder     = _head.purchaseorder
                                                 and _rodtep.purchaseorderitem = _head.purchaseorderitem
{
  key       _head.purchaseorder       as Purchaseorder,
  key       _head.purchaseorderitem   as Purchaseorderitem,
  key       _head.headid              as Headid,
  key       _adv.itemid               as Itemid_adv,
  key       _coo.itemid               as Itemid_coo,
  key       _epcg.itemid              as Itemid_epcg,
  key       _igcr.itemid              as Itemid_igcr,
  key       _rodtep.itemid            as Itemid_rodtep,

            _head.material            as Material,
            _head.orderquantityunit   as Orderquantityunit,
            @Semantics.quantity.unitOfMeasure: 'Orderquantityunit'
            _head.orderquantity       as Orderquantity,
            _head.documentcurrency    as Documentcurrency,
            @Semantics.amount.currencyCode: 'Documentcurrency'
            _head.poamtinr            as Poamtinr,
            @Semantics.amount.currencyCode: 'Documentcurrency'
            _head.poamtusd            as Poamtusd,
            _head.refpo               as Refpo,
            _head.status              as Status,


            _adv.purchaseorder        as Purchaseorder_adv,
            _adv.purchaseorderitem    as Purchaseorderitem_adv,
            _adv.material2             as Material_adv,
            _adv.headid               as Headid_adv,
            _adv.invunit              as Invunit_adv,
            @Semantics.quantity.unitOfMeasure: 'Invunit_adv'
            _adv.invqty               as Invqty_adv,
            _adv.invcurr              as Invcurr_adv,
            @Semantics.amount.currencyCode: 'Invcurr_adv'
            _adv.invamt               as Invamt_adv,
            _adv.adv_no               as AdvNo_adv,
            _adv.advunit              as Advunit_adv,
            @Semantics.quantity.unitOfMeasure: 'Advunit_adv'
            _adv.advqty               as Advqty_adv,
            _adv.advcurr              as Advcurr_adv,
            @Semantics.amount.currencyCode: 'Advcurr_adv'
            _adv.advamt               as Advamt_adv,
            _adv.advcurr_usd          as AdvcurrUsd_adv,
            @Semantics.amount.currencyCode: 'AdvcurrUsd_adv'
            _adv.advamt_usd           as AdvamtUsd_adv,


            _coo.purchaseorder        as Purchaseorder_coo,
            _coo.purchaseorderitem    as Purchaseorderitem_coo,
            _coo.material             as Material_coo,
            _coo.headid               as Headid_coo,
            _coo.invunit              as Invunit_coo,
            @Semantics.quantity.unitOfMeasure: 'Invunit_coo'
            _coo.invqty               as Invqty_coo,
            _coo.invcurr              as Invcurr_coo,
            @Semantics.amount.currencyCode: 'Invcurr_coo'
            _coo.invamt               as Invamt_coo,
            _coo.adv_no               as AdvNo_coo,
            _coo.advunit              as Advunit_coo,
            @Semantics.quantity.unitOfMeasure: 'Advunit_coo'
            _coo.advqty               as Advqty_coo,
            _coo.advcurr              as Advcurr_coo,
            @Semantics.amount.currencyCode: 'Advcurr_coo'
            _coo.advamt               as Advamt_coo,


            _epcg.purchaseorder       as Purchaseorder_epcg,
            _epcg.purchaseorderitem   as Purchaseorderitem_epcg,
            _epcg.material            as Material_epcg,
            _epcg.headid              as Headid_epcg,
            _epcg.invunit             as Invunit_epcg,
            @Semantics.quantity.unitOfMeasure: 'Invunit_epcg'
            _epcg.invqty              as Invqty_epcg,
            _epcg.invcurr             as Invcurr_epcg,
            @Semantics.amount.currencyCode: 'Invcurr_epcg'
            _epcg.invamt              as Invamt_epcg,
            _epcg.adv_no              as AdvNo_epcg,
            _epcg.advunit             as Advunit_epcg,
            @Semantics.quantity.unitOfMeasure: 'Advunit_epcg'
            _epcg.advqty              as Advqty_epcg,
            _epcg.advcurr             as Advcurr_epcg,
            @Semantics.amount.currencyCode: 'Advcurr_epcg'
            _epcg.advamt              as Advamt_epcg,


            _igcr.purchaseorder       as Purchaseorder_igcr,
            _igcr.purchaseorderitem   as Purchaseorderitem_igcr,
            _igcr.product            as Material_igcr,
            _igcr.headid              as Headid_igcr,
            _igcr.invunit             as Invunit_igcr,
            @Semantics.quantity.unitOfMeasure: 'Invunit_igcr'
            _igcr.invqty              as Invqty_igcr,
            _igcr.invcurr             as Invcurr_igcr,
            @Semantics.amount.currencyCode: 'Invcurr_igcr'
            _igcr.invamt              as Invamt_igcr,
            _igcr.adv_no              as AdvNo_igcr,
            _igcr.advunit             as Advunit_igcr,
            @Semantics.quantity.unitOfMeasure: 'Advunit_igcr'
            _igcr.advqty              as Advqty_igcr,
            _igcr.advcurr             as Advcurr_igcr,
            @Semantics.amount.currencyCode: 'Advcurr_igcr'
            _igcr.advamt              as Advamt_igcr,


            _rodtep.purchaseorder     as Purchaseorder_rodtep,
            _rodtep.purchaseorderitem as Purchaseorderitem_rodtep,
            _rodtep.material          as Material_rodtep,
            _rodtep.headid            as Headid_rodtep,
            _rodtep.invunit           as Invunit_rodtep,
            @Semantics.quantity.unitOfMeasure: 'Invunit_rodtep'
            _rodtep.invqty            as Invqty_rodtep,
            _rodtep.invcurr           as Invcurr_rodtep,
            @Semantics.amount.currencyCode: 'Invcurr_rodtep'
            _rodtep.invamt            as Invamt_rodtep,
            _rodtep.adv_no            as AdvNo_rodtep,
            _rodtep.advunit           as Advunit_rodtep,
            @Semantics.quantity.unitOfMeasure: 'Advunit_rodtep'
            _rodtep.advqty            as Advqty_rodtep,
            _rodtep.advcurr           as Advcurr_rodtep,
            @Semantics.amount.currencyCode: 'Advcurr_rodtep'
            _rodtep.advamt            as Advamt_rodtep



}
