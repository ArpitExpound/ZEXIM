@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Rodtep Value Help'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zc_rodtep_vh
  as select from ztt_rodtep_head
  association [0..1] to ZC_RODTEP_AVABAL_V as _avlb on _avlb.adv_no = ztt_rodtep_head.rodtep_ecsno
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
      remark_1          as Remark1,
      @Semantics.amount.currencyCode : 'LcifCurr'
      case when _avlb.AVL_BAL is not initial then amt_inr - _avlb.AVL_BAL
      else amt_inr end  as avl_bal

      //      created_by        as CreatedBy,
      //      created_at        as CreatedAt,
      //      last_changed_by   as LastChangedBy,
      //      last_changed_at   as LastChangedAt
}
where
  status <> 'Close'
