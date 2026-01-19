@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'COO Value Help View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZC_COO_VH
  as select from    zcoo_fta_item
  //  association [1] to zcoo_fta_head as _head on $projection.HeaderId = _head.id
    left outer join zcoo_fta_head   as _head on zcoo_fta_item.header_id = _head.id
    left outer join ZC_COO_AVABAL_V as _avlb on _head.fta_cer_no = _avlb.adv_no
{
  key zcoo_fta_item.itemid            as Itemid,
      zcoo_fta_item.type              as Type,
      zcoo_fta_item.header_id         as HeaderId,
      zcoo_fta_item.product           as Product,
      @Semantics.quantity.unitOfMeasure : 'Baseunit'
      zcoo_fta_item.quantity          as Quantity,
      zcoo_fta_item.baseunit          as Baseunit,
      zcoo_fta_item.hsn_code          as HsnCode,
      zcoo_fta_item.remark_2          as Remark2,
      //      zcoo_fta_item.created_by      as CreatedBy,
      //      zcoo_fta_item.created_at      as CreatedAt,
      //      zcoo_fta_item.last_changed_by as LastChangedBy,
      //      zcoo_fta_item.last_changed_at as LastChangedAt,
      _head.id                        as Id,
      _head.type                      as itemType,
      _head.system_no                 as SystemNo,
      _head.fta_cer_no                as FtaCerNo,
      _head.fta_cer_dat               as FtaCerDat,
      _head.supp_code                 as SuppCode,
      _head.supp_name                 as SuppName,
      _head.supp_country              as SuppCountry,
      _head.cust_code                 as CustCode,
      _head.cust_name                 as CustName,
      _head.cust_country              as CustCountry,
      @Semantics.amount.currencyCode : 'DutySaveCurr'
      _head.duty_save_inr             as DutySaveInr,
      _head.duty_save_curr            as DutySaveCurr,
      _head.duty_save_per             as DutySavePer,
      _head.status                    as Status,
      _head.remark_1                  as Remark1,
      //      _head.created_by as CreatedBy,
      //      _head.created_at as CreatedAt,
      //      _head.last_changed_by as LastChangedBy,
      //      _head.last_changed_at as LastChangedAt
      @Semantics.amount.currencyCode : 'DutySaveCurr'
      case when _avlb.AVL_BALANCE is not initial then _head.duty_save_inr - _avlb.AVL_BALANCE
      else _head.duty_save_inr end    as AVL_BAL,
      @Semantics.quantity.unitOfMeasure: 'Baseunit'
      case when _avlb.avl_qty is not initial then zcoo_fta_item.quantity - _avlb.avl_qty
      else zcoo_fta_item.quantity end as avl_qty

}
where
  _head.status <> 'Close'
