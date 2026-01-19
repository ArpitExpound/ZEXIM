@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for coo fta'

define root view entity zi_coo_fta_head
  as select from zcoo_fta_head
  composition [0..*] of zi_coo_fta_item as coo_fta_item
  association [0..1] to ZC_COO_AVABAL_V as _AVABAL on _AVABAL.adv_no = zcoo_fta_head.fta_cer_no
{
  key id                     as Id,
      type                   as Type,
      system_no              as SystemNo,
      fta_cer_no             as FtaCerNo,
      fta_cer_dat            as FtaCerDat,
      supp_code              as SuppCode,
      supp_name              as SuppName,
      supp_country           as SuppCountry,
      cust_code              as CustCode,
      cust_name              as CustName,
      cust_country           as CustCountry,
      @Semantics.amount.currencyCode:'DutySaveCurr'
      duty_save_inr          as DutySaveInr,
      duty_save_curr         as DutySaveCurr,
      duty_save_per          as DutySavePer,
      status                 as Status,
      case status
      when 'Open' then 3
      when 'Close' then 1
      end                    as Criticality,
      remark_1               as Remark1,
      user_input_tetx,
      @Semantics.user.createdBy: true
      created_by             as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at             as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      last_changed_by        as LastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      last_changed_at        as LastChangedAt,
      @Semantics.amount.currencyCode:'DutySaveCurr'
      case when _AVABAL.AVL_BALANCE is not initial then duty_save_inr - _AVABAL.AVL_BALANCE
      else duty_save_inr end as AVL_BAL,

      coo_fta_item
}
