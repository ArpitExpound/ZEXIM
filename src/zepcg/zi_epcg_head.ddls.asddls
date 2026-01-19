@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for EPCG Header'
define root view entity zi_epcg_head
  as select from zepcg_head
  composition [0..*] of ZI_EPCG_ITEM       as _EPCG_ITEM
  association [0..1] to ZC_EPCG_VALUES     as _item  on zepcg_head.id = _item.header_id
  association [0..1] to ZC_EPCG_VALUES_FOB as _item2 on zepcg_head.id = _item2.header_id
  association [0..1] to ZC_EPCG_AVABAL_V   as _epcg  on _epcg.adv_no = zepcg_head.licence_no

{
  key id                                     as Id,
      system_no                              as SystemNo,
      file_no                                as FileNo,
      licence_no                             as LicenceNo,
      issue_date                             as IssueDate,
      imp_validity                           as ImpValidity,
      exp_validity                           as ExpValidity,
      port                                   as Port,
      lcno                                   as Lcno,
      lc_date                                as LcDate,
      @Semantics.amount.currencyCode : 'CifCurr'
      _item.CifValue,
      //      cif_value                as CifValue,
      _item.duty_saved_curr                  as CifCurr,
      //      cif_curr                 as CifCurr,
      inrcif_curr                            as InrCifCurr,
      @Semantics.amount.currencyCode : 'InrCifCurr'
      inrcif_amnt                            as InrCifAmnt,
      ex_rate_imp                            as ExRateImp,
      @Semantics.amount.currencyCode : 'FobCurr'
      _item2.FobValue,
      //      fob_value                as FobValue,
      _item2.duty_saved_curr                 as FobCurr,
      //      fob_curr                 as FobCurr,
      inrfob_curr                            as InrFobCurr,
      @Semantics.amount.currencyCode : 'InrFobCurr'
      inrfob_amnt                            as InrFobAmnt,
      ex_rate_exp                            as ExRateExp,
      foreign_curr                           as ForeignCurr,
      @Semantics.amount.currencyCode : 'ImpAmendmentcurr'
      imp_amendmentvalue                     as ImpAmendmentvalue,
      imp_amendmentcurr                      as ImpAmendmentcurr,
      @Semantics.amount.currencyCode : 'ImpinrAmendmentcurr'
      impinr_amendmentvalue                  as ImpinrAmendmentvalue,
      impinr_amendmentcurr                   as ImpinrAmendmentcurr,
      imp_revalidation                       as ImpRevalidation,
      @Semantics.amount.currencyCode : 'ExpAmendmentcurr'
      exp_amendmentvalue                     as ExpAmendmentvalue,
      exp_amendmentcurr                      as ExpAmendmentcurr,
      @Semantics.amount.currencyCode : 'ExpinrAmendmentcurr'
      exp_amendmentvalue                     as ExpinrAmendmentvalue,
      exp_amendmentcurr                      as ExpinrAmendmentcurr,
      exp_revalidation                       as ExpRevalidation,
      @Semantics.amount.currencyCode : 'DutySavedcurr'
      duty_savedvalue                        as DutySavedvalue,
      duty_savedcurr                         as DutySavedcurr,
      bond_no                                as BondNo,
      bond_date                              as BondDate,
      @Semantics.amount.currencyCode : 'BondCurrency'
      bond_value                             as BondValue,
      bond_currency                          as BondCurrency,
      bank_guarantee_no                      as BankGuaranteeNo,
      bank_guarantee_date                    as BankGuaranteeDate,
      @Semantics.amount.currencyCode : 'BankGuaranteeCurr'
      bank_guarantee_value                   as BankGuaranteeValue,
      bank_guarantee_curr                    as BankGuaranteeCurr,
      bank_guarantee_per                     as BankGuaranteePer,
      supp_manufacturers_no                  as SuppManufacturersNo,
      supp_manufacturers_name                as SuppManufacturersName,
      supp_manufacturers_name1               as SuppManufacturersName1,
      supp_manufacturers_name2               as SuppManufacturersName2,
      supp_manufacturers_addr                as SuppManufacturersAddr,
      avr_exp_performance                    as AvrExpPerformance,
      avr_exp_performancecurr                as avrexpperformancecurr,
      status                                 as Status,

      case status
      when 'Open'    then 3
      when 'Close'   then 1
      end                                    as Criticality,

      remark_1                               as Remark1,
      @Semantics.user.createdBy: true
      created_by                             as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at                             as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      last_changed_by                        as LastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      last_changed_at                        as LastChangedAt,
      @Semantics.amount.currencyCode : 'CifCurr'
      //      ( _item.CifValue - _epcg.invamt ) as avl_bal,
      ( _item.CifValue - _epcg.avl_balance ) as avl_balance,

      user_input_tetx                        as user_input_tetx,

      _EPCG_ITEM

}
