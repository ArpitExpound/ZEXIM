@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help For IGCR BOND'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZC_IGCR_BOND_VH
  as select from    zigcrbond_item
  //  association [1] to zigcrbond_head as _head on $projection.HeaderId = _head.id
    left outer join zigcrbond_head   as _head on zigcrbond_item.header_id = _head.id
    left outer join ZC_IGCR_AVABAL_V as _avlb on _avlb.adv_no = _head.bond_no
{
  key zigcrbond_item.itemid           as Itemid,
      zigcrbond_item.header_id        as HeaderId,
      zigcrbond_item.lineitem         as Lineitem,
      zigcrbond_item.matnr            as Matnr,
      zigcrbond_item.maktx            as Maktx,
      @Semantics.quantity.unitOfMeasure : 'Baseunit'
      zigcrbond_item.quatity          as Quatity,
      zigcrbond_item.baseunit         as Baseunit,
      zigcrbond_item.hns_code         as HnsCode,
      zigcrbond_item.hns_desc         as HnsDesc,
      zigcrbond_item.material_rate    as MaterialRate,
      @Semantics.amount.currencyCode : 'AssessableWaerk'
      zigcrbond_item.assessable_value as AssessableValue,
      zigcrbond_item.assessable_waerk as AssessableWaerk,
      @Semantics.amount.currencyCode : 'BasicWaerk'
      zigcrbond_item.basic_sws        as BasicSws,
      zigcrbond_item.basic_waerk      as BasicWaerk,
      @Semantics.amount.currencyCode : 'IgstWaerk'
      zigcrbond_item.igst             as Igst,
      zigcrbond_item.igst_waerk       as IgstWaerk,
      @Semantics.amount.currencyCode : 'TotalDutyWaerk'
      zigcrbond_item.total_duty       as TotalDuty,
      zigcrbond_item.total_duty_waerk as TotalDutyWaerk,
      zigcrbond_item.remark_2         as Remark2,
      //    zigcrbond_item.created_by as CreatedBy,
      //    zigcrbond_item.created_at as CreatedAt,
      //    zigcrbond_item.last_changed_by as LastChangedBy,
      //    zigcrbond_item.last_changed_at as LastChangedAt,
      _head.id                        as Id,
      _head.system_no                 as SystemNo,
      _head.file_no                   as FileNo,
      _head.bond_no                   as BondNo,
      _head.bond_date                 as BondDate,
      @Semantics.amount.currencyCode : 'BondCurrency'
      _head.bond_amount               as BondAmount,
      _head.bond_currency             as BondCurrency,
      _head.ex_rate                   as ExRate,
      _head.bg_perct                  as BgPerct,
      @Semantics.amount.currencyCode : 'BgCurrency'
      _head.bg_amount                 as BgAmount,
      _head.bg_currency               as BgCurrency,
      _head.bg_port_code              as BgPortCode,
      _head.bond_exp_date             as BondExpDate,
      @Semantics.quantity.unitOfMeasure : 'AmendmentQtyUnit'
      _head.amendment_qty             as AmendmentQty,
      _head.amendment_qty_unit        as AmendmentQtyUnit,
      _head.amendment_date            as AmendmentDate,
      _head.status                    as Status,
      _head.remark_1                  as Remark1,
      @Semantics.amount.currencyCode : 'BondCurrency'
      case when _avlb.AVL_BAL is not initial then _head.bond_amount - _avlb.AVL_BAL
      else _head.bond_amount end      as avl_bal,

      @Semantics.quantity.unitOfMeasure : 'Baseunit'      
      case when _avlb.avl_qty is not initial then ( zigcrbond_item.quatity - _avlb.avl_qty )
      else zigcrbond_item.quatity end as avl_qty
      //    _head.created_by as CreatedBy,
      //    _head.created_at as CreatedAt,
      //    _head.last_changed_by as LastChangedBy,
      //    _head.last_changed_at as LastChangedAt
}
where
  _head.status <> 'Close'
