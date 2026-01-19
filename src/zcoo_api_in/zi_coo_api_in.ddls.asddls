@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for COO/FTA API'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_COO_API_IN
  as select from zcoo_fta_head as _HEAD
  association [0..*] to zcoo_fta_item as _ITEM on _ITEM.header_id = _HEAD.id
{

  key       _HEAD.id              as Id,
  key       _ITEM.itemid          as Itemid,
            _HEAD.type            as Type,
            _HEAD.system_no       as SystemNo,
            _HEAD.fta_cer_no      as FtaCerNo,
            _HEAD.fta_cer_dat     as FtaCerDat,
            _HEAD.supp_code       as SuppCode,
            _HEAD.supp_name       as SuppName,
            _HEAD.supp_country    as SuppCountry,
            _HEAD.cust_code       as CustCode,
            _HEAD.cust_name       as CustName,
            _HEAD.cust_country    as CustCountry,
            @Semantics.amount.currencyCode: 'DutySaveCurr'
            _HEAD.duty_save_inr   as DutySaveInr,
            _HEAD.duty_save_curr  as DutySaveCurr,
            _HEAD.duty_save_per   as DutySavePer,
            _HEAD.status          as Status,
            _HEAD.remark_1        as Remark1,
            _HEAD.user_input_tetx as user_input_tetx,

            _ITEM.type            as Type_ITEM,
            _ITEM.header_id       as HeaderId,
            _ITEM.product         as Product,
            @Semantics.quantity.unitOfMeasure: 'Baseunit'
            _ITEM.quantity        as Quantity,
            _ITEM.baseunit        as Baseunit,
            _ITEM.hsn_code        as HsnCode,
            _ITEM.remark_2        as Remark2,
            _ITEM.user_input_tetx as user_input_tetx2

}
