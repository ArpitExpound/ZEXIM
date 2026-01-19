@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for RODETP HEADER TABLE'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_RODTEP_HEAD
  as select from ztt_rodtep_head
  --composition of target_data_source_name as _association_name
  association [0..1] to ZC_RODTEP_AVABAL_V as _AVLB on _AVLB.adv_no = ztt_rodtep_head.rodtep_ecsno
{
  key headid            as Headid,
      system_no         as SystemNo,
      rodtep_ecsno      as RodtepEcsno,
      rodtep_issuedt    as RodtepIssuedt,
      validty_dt        as ValidtyDt,
      lcif_curr         as LcifCurr,
      @Semantics.amount.currencyCode : 'LcifCurr'
      amt_inr           as AmtInr,
      port_reg          as PortReg,
      no_shpbill        as NoShpbill,
      shpbill_year      as ShpbillYear,
      shipbill_realstat as ShipbillRealstat,
      status            as Status,
      case status
      when 'Open' then 3
      when 'Close' then 1
      end               as Criticality,
      remark_1          as Remark1,
      user_input_tetx   as user_input_tetx,
      created_by        as CreatedBy,
      created_at        as CreatedAt,
      last_changed_by   as LastChangedBy,
      last_changed_at   as LastChangedAt,
      @Semantics.amount.currencyCode : 'LcifCurr'
      case when _AVLB.AVL_BAL is not initial then amt_inr - _AVLB.AVL_BAL
      else amt_inr end  as AVL_BAL
      -- _association_name // Make association public
}
