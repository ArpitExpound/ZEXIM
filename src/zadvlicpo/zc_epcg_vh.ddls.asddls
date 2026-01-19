@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help View For EPCG Master'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZC_EPCG_VH
  as select from    zepcg_item
//    association [1]    to zepcg_head       as _head on $projection.HeaderId = _head.id
//    association [1] to ZC_EPCG_AVABAL_V as _epcg on _head.licence_no = _epcg.adv_no
  
    left outer join zepcg_head       as _head on zepcg_item.header_id = _head.id
    left outer join ZC_EPCG_AVABAL_V as _epcg on _epcg.adv_no = _head.licence_no
{
  key zepcg_item.itemid              as Itemid,
      _head.system_no                as SystemNo,
      _head.file_no                  as FileNo,
      _head.licence_no               as LicenceNo,
      zepcg_item.header_id           as HeaderId,
      zepcg_item.lineitmid           as Lineitmid,
      zepcg_item.type                as Type,
      zepcg_item.matnr               as Matnr,
      zepcg_item.maktx               as Maktx,
      @Semantics.quantity.unitOfMeasure : 'Baseunit'
      zepcg_item.quatity             as Quatity,
      zepcg_item.baseunit            as Baseunit,
      zepcg_item.hsn_code            as HsnCode,
      @Semantics.amount.currencyCode : 'DutySavedCurr'
      zepcg_item.duty_saved          as DutySaved,
      zepcg_item.duty_saved_curr     as DutySavedCurr_item,
      zepcg_item.certificate_no      as CertificateNo,
      zepcg_item.certificate_date    as CertificateDate,
      zepcg_item.remark_2            as Remark2,
      //      zepcg_item.created_by          as CreatedBy,
      //      zepcg_item.created_at          as CreatedAt,
      //      zepcg_item.last_changed_by     as LastChangedBy,
      //      zepcg_item.last_changed_at     as LastChangedAt,
      _head.id                       as Id,
      _head.issue_date               as IssueDate,
      _head.imp_validity             as ImpValidity,
      _head.exp_validity             as ExpValidity,
      _head.port                     as Port,
      _head.lcno                     as Lcno,
      _head.lc_date                  as LcDate,
      @Semantics.amount.currencyCode : 'CifCurr'
      _head.cif_value                as CifValue,
      _head.cif_curr                 as CifCurr,
      _head.inrcif_curr              as InrcifCurr,
      @Semantics.amount.currencyCode : 'InrCifCurr'
      _head.inrcif_amnt              as InrcifAmnt,
      _head.ex_rate_imp              as ExRateImp,
      @Semantics.amount.currencyCode : 'FobCurr'
      _head.fob_value                as FobValue,
      _head.fob_curr                 as FobCurr,
      _head.inrfob_curr              as InrfobCurr,
      @Semantics.amount.currencyCode : 'InrfobCurr'
      _head.inrfob_amnt              as InrfobAmnt,
      _head.ex_rate_exp              as ExRateExp,
      _head.foreign_curr             as ForeignCurr,
      @Semantics.amount.currencyCode : 'ImpAmendmentcurr'
      _head.imp_amendmentvalue       as ImpAmendmentvalue,
      _head.imp_amendmentcurr        as ImpAmendmentcurr,
      @Semantics.amount.currencyCode : 'ImpinrAmendmentcurr'
      _head.impinr_amendmentvalue    as ImpinrAmendmentvalue,
      _head.impinr_amendmentcurr     as ImpinrAmendmentcurr,
      _head.imp_revalidation         as ImpRevalidation,
      @Semantics.amount.currencyCode : 'ExpAmendmentcurr'
      _head.exp_amendmentvalue       as ExpAmendmentvalue,
      _head.exp_amendmentcurr        as ExpAmendmentcurr,
      @Semantics.amount.currencyCode : 'ExpinrAmendmentcurr'
      _head.expinr_amendmentvalue    as ExpinrAmendmentvalue,
      _head.expinr_amendmentcurr     as ExpinrAmendmentcurr,
      _head.exp_revalidation         as ExpRevalidation,
      @Semantics.amount.currencyCode : 'DutySavedcurr'
      _head.duty_savedvalue          as DutySavedvalue,
      _head.duty_savedcurr           as DutySavedcurr,
      _head.bond_no                  as BondNo,
      _head.bond_date                as BondDate,
      @Semantics.amount.currencyCode : 'BondCurrency'
      _head.bond_value               as BondValue,
      _head.bond_currency            as BondCurrency,
      _head.bank_guarantee_no        as BankGuaranteeNo,
      _head.bank_guarantee_date      as BankGuaranteeDate,
      @Semantics.amount.currencyCode : 'BankGuaranteeCurr'
      _head.bank_guarantee_value     as BankGuaranteeValue,
      _head.bank_guarantee_curr      as BankGuaranteeCurr,
      _head.bank_guarantee_per       as BankGuaranteePer,
      _head.supp_manufacturers_no    as SuppManufacturersNo,
      _head.supp_manufacturers_name  as SuppManufacturersName,
      _head.supp_manufacturers_name1 as SuppManufacturersName1,
      _head.supp_manufacturers_name2 as SuppManufacturersName2,
      _head.supp_manufacturers_addr  as SuppManufacturersAddr,
      _head.avr_exp_performance      as AvrExpPerformance,
      _head.status                   as Status,
      _head.remark_1                 as Remark1,
      @Semantics.amount.currencyCode : 'CifCurr'
      case when _epcg.avl_balance is not initial then ( _head.cif_value - _epcg.avl_balance )
      else _head.cif_value end       as avl_balance,
      @Semantics.quantity.unitOfMeasure : 'Baseunit'
      case when  _epcg.avl_qty is not initial then ( zepcg_item.quatity - _epcg.avl_qty )
      else zepcg_item.quatity end as avl_qty


      //      _epcg,
      //      _head

}
where
  _head.status <> 'Close'
