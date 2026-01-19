@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for EPCG Item'
define view entity ZI_EPCG_ITEM
  as select from zepcg_item
  association to parent zi_epcg_head as _EPCG_HEAD on $projection.HeaderId = _EPCG_HEAD.Id
{
  key itemid           as Itemid,
      header_id        as HeaderId,
      lineitmid        as LineItemID,
      type             as Type,
      matnr            as Matnr,
      maktx            as Maktx,
      @Semantics.quantity.unitOfMeasure : 'Baseunit'
      quatity          as Quatity,
      baseunit         as Baseunit,
      hsn_code         as HsnCode,
      @Semantics.amount.currencyCode : 'DutySavedCurr'
      duty_saved       as DutySaved,
      duty_saved_curr  as DutySavedCurr,
      certificate_no   as CertificateNo,
      certificate_date as CertificateDate,
      remark_2         as Remark2,
      @Semantics.user.createdBy: true
      created_by       as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at       as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      last_changed_by  as LastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      last_changed_at  as LastChangedAt,
      auto_number      as auto_number,
      user_input_tetx  as user_input_tetx,
      _EPCG_HEAD

}
