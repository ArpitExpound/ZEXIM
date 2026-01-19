@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for coo fta Item'

define view entity zi_coo_fta_item
  as select from zcoo_fta_item
  association to parent zi_coo_fta_head as coo_fta_head on $projection.HeaderId = coo_fta_head.Id
{

  key zcoo_fta_item.itemid          as Itemid,
      zcoo_fta_item.header_id       as HeaderId,
      zcoo_fta_item.type            as Type,
      zcoo_fta_item.product         as Product,
      @Semantics.quantity.unitOfMeasure: 'Baseunit'
      zcoo_fta_item.quantity        as Quantity,
      zcoo_fta_item.baseunit        as Baseunit,
      zcoo_fta_item.hsn_code        as HsnCode,
      zcoo_fta_item.remark_2        as Remark2,
      @Semantics.user.createdBy: true
      zcoo_fta_item.created_by      as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      zcoo_fta_item.created_at      as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      zcoo_fta_item.last_changed_by as LastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      zcoo_fta_item.last_changed_at as LastChangedAt,
      user_input_tetx,

      coo_fta_head

}
