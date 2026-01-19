@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for IGCR Bond'

define root view entity ZI_IGCRBOND_HEAD
  as select from zigcrbond_head
  composition [0..*] of ZI_IGCRBOND_ITEM as _IGCRBOND_ITEM
  association [0..1] to ZC_IGCR_AVABAL_V as _AVLB on _AVLB.adv_no = zigcrbond_head.bond_no
  and _AVLB.invcurr = zigcrbond_head.bond_currency
{
  key id                   as Id,
      system_no            as SystemNo,
      file_no              as FileNo,
      bond_no              as BondNo,
      bond_date            as BondDate,
      @Semantics.amount.currencyCode : 'BondCurrency'
      bond_amount          as BondAmount,
      bond_currency        as BondCurrency,
      ex_rate              as ExRate,
      bg_perct             as BgPerct,
      @Semantics.amount.currencyCode : 'BgCurrency'
      bg_amount            as BgAmount,
      bg_currency          as BgCurrency,
      bg_port_code         as BgPortCode,
      bond_exp_date        as BondExpDate,
      @Semantics.quantity.unitOfMeasure : 'AmendmentQtyUnit'
      amendment_qty        as AmendmentQty,
      amendment_qty_unit   as AmendmentQtyUnit,
      amendment_date       as AmendmentDate,
      status               as Status,

      case status
      when 'Open'    then 3
      when 'Close'   then 1
      
      end                  as Criticality,

      remark_1             as Remark1,
      user_input_tetx,
      @Semantics.user.createdBy: true
      created_by           as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at           as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      last_changed_by      as LastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      last_changed_at      as LastChangedAt,
      @Semantics.amount.currencyCode : 'BondCurrency'
      case when _AVLB.AVL_BAL is not initial then bond_amount - _AVLB.AVL_BAL
      else bond_amount end as BAL_AMT,

      _IGCRBOND_ITEM
}
