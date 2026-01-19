@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Adv License Header Root View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zI_advlic_head
  as select from ztt_advlic_head
  composition [0..*] of zI_advlic_ITEM      as _ADV_ITEM

  association [0..1] to ZC_ADVCLIC_CIFVALUE as _CIFVALUE       on ztt_advlic_head.headid = _CIFVALUE.headid
  association [0..1] to ZC_ADVCLIC_CIFVUSD  as _CIFVALUEUSD    on ztt_advlic_head.headid = _CIFVALUEUSD.headid
  association [0..1] to ZC_ADVCLIC_FOBVALUE as _FOBVALUE       on ztt_advlic_head.headid = _FOBVALUE.headid
  association [1]    to ZC_ADVCLIC_FOBVUSD     as _FOBVALUEUSD on ztt_advlic_head.headid = _FOBVALUEUSD.headid
  association [0..1] to ZC_ADVLC_AVABAL_V   as _adc            on $projection.AdvNo = _adc.adv_no

{
  key headid                                        as Headid,

      zcategory                                     as Zcategory,
      system_no                                     as SystemNo,
      file_no                                       as FileNo,
      adv_no                                        as AdvNo,
      adv_date                                      as AdvDate,
      imp_date                                      as ImpDate,
      exp_date                                      as ExpDate,
      por                                           as Por,
      lcno_date                                     as LcnoDate,
      lc_date                                       as LcDate,
      //      lcif_curr       as LcifCurr,
      _CIFVALUEUSD.imp_curr                         as LcifCurr,
      @Semantics.amount.currencyCode : 'LcifCurr'
      //_CIFVALUEUSD.impamt_usd                       as LcifAmount,
           lcif_amount     as LcifAmount,
      exr_imp                                       as ExrImp,
      //      lfvf_curr             as LfvfCurr,
      _FOBVALUEUSD.imp_curr                         as LfvfCurr,
      @Semantics.amount.currencyCode : 'LfvfCurr'
            lfvf_amount           as LfvfAmount,
      //_FOBVALUEUSD.impamt_usd                       as LfvfAmount,

      exr_exp                                       as ExrExp,
      for_curr                                      as ForCurr,
      sion_no                                       as SionNo,
      imp_re_date                                   as ImpReDate,
      exp_re_date                                   as ExpReDate,
      val_add                                       as ValAdd,
      ds_curr                                       as DsCurr,
      @Semantics.amount.currencyCode : 'DsCurr'
      ds_val                                        as DsVal,
      ds_per                                        as DsPer,
      bond_no                                       as BondNo,
      bond_date                                     as BondDate,
      @Semantics.amount.currencyCode : 'BondCurrency'
      bond_amount                                   as BondAmount,
      bond_currency                                 as BondCurrency,
      bg_no                                         as BgNo,
      bg_date                                       as BgDate,
      bg_curr                                       as BgCurr,
      @Semantics.amount.currencyCode : 'BgCurr'
      bg_amount                                     as BgAmount,
      bg_per                                        as BgPer,
      sum_add                                       as SumAdd,
      status                                        as Status,
      case status
           when 'Open'    then 3
           when 'Close'   then 1
           end                                      as Criticality,
      remark_1                                      as Remark1,
      //Added below fields by rutikk 27.01.2025
      _CIFVALUE.impinr_curr                         as inrcif_curr,
      //      inrcif_curr          as inrcif_curr,
      @Semantics.amount.currencyCode : 'inrcif_curr'
      //            @DefaultAggregation: #SUM

      _CIFVALUE.impamt_inr                          as inrcif_amount,
      //      inrcif_amount        as inrcif_amount,

      //      inrfvf_curr           as inrfvf_curr,

      _FOBVALUE.impinr_curr                         as inrfvf_curr,
      @Semantics.amount.currencyCode : 'inrfvf_curr'
      //      inrfvf_amount         as inrfvf_amount,
      _FOBVALUE.impamt_inr                          as inrfvf_amount,

      lcno_no                                       as lcno_no,
      manf_name                                     as manf_name,
      manf_name1                                    as manf_name1,
      manf_name2                                    as manf_name2,
      for_curr                                      as for_curr,
      created_by                                    as CreatedBy,
      created_at                                    as CreatedAt,
      last_changed_by                               as LastChangedBy,
      last_changed_at                               as LastChangedAt,
      @Semantics.amount.currencyCode : 'LcifCurr'
      (_CIFVALUEUSD.impamt_usd - _adc.AVAL_BALANCE) as advbal,

      _ADV_ITEM,
      _adc

}
