@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface  View for ADVLCENSE'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_ADVLICENSE_API_IN
  as select from ztt_advlic_head1 as _head
  association [0..*] to ztt_advlic_item1 as _item on _head.headid = _item.headid
{
  key _item.itemid           as Itemid,
  key _head.headid           as Headid_H,

      _item.headid           as Headid,
      _item.impitem          as Impitem,
      _item.zcategory        as Zcategory,
      _item.matnr            as Matnr,
      _item.impitem_licno    as ImpitemLicno,
      _item.ibaseunit        as Ibaseunit,
      @Semantics.quantity.unitOfMeasure: 'Ibaseunit'
      _item.iquatity         as Iquatity,
      _item.ihns_code        as IhnsCode,
      _item.ihns_desc        as IhnsDesc,
      _item.imp_curr         as ImpCurr,
      @Semantics.amount.currencyCode: 'ImpCurr'
      _item.imp_amount       as ImpAmount,
      _item.impamd_curr      as ImpamdCurr,
      @Semantics.amount.currencyCode: 'ImpamdCurr'
      _item.impamd_amount    as ImpamdAmount,
      _item.expitem          as Expitem,
      _item.expitem_licno    as ExpitemLicno,
      _item.ebaseunit        as Ebaseunit,
      @Semantics.quantity.unitOfMeasure: 'Ebaseunit'
      _item.equatity         as Equatity,
      _item.ehns_code        as EhnsCode,
      _item.emp_curr         as EmpCurr,
      @Semantics.amount.currencyCode: 'EmpCurr'
      _item.emp_amount       as EmpAmount,
      _item.empamd_curr      as EmpamdCurr,
      @Semantics.amount.currencyCode: 'EmpamdCurr'
      _item.empamd_amount    as EmpamdAmount,
      _item.remark_2         as Remark2,
      _item.impinr_curr      as ImpinrCurr,
      @Semantics.amount.currencyCode: 'ImpinrCurr'
      _item.impinr_amount    as ImpinrAmount,
      _item.impinramd_curr   as ImpinramdCurr,
      @Semantics.amount.currencyCode: 'ImpinramdCurr'
      _item.impinramd_amount as ImpinramdAmount,
      _item.empinr_curr      as EmpinrCurr,
      @Semantics.amount.currencyCode: 'EmpinrCurr'
      _item.empinr_amount    as EmpinrAmount,
      _item.empinramd_curr   as EmpinramdCurr,
      @Semantics.amount.currencyCode: 'EmpinramdCurr'
      _item.empinramd_amount as EmpinramdAmount,
      _item.user_input_tetx  as user_input_tetx2,
      //      _head.headid           as Headid_H,
      _head.zcategory        as Zcategory_H,
      _head.system_no        as SystemNo,
      _head.file_no          as FileNo,
      _head.adv_no           as AdvNo,
      _head.adv_date         as AdvDate,
      _head.imp_date         as ImpDate,
      _head.exp_date         as ExpDate,
      _head.por              as Por,
      _head.lcno_date        as LcnoDate,
      _head.lc_date          as LcDate,
      _head.lcif_curr        as LcifCurr,
      @Semantics.amount.currencyCode: 'LcifCurr'
      _head.lcif_amount      as LcifAmount,
      _head.exr_imp          as ExrImp,
      _head.lfvf_curr        as LfvfCurr,
      @Semantics.amount.currencyCode: 'LfvfCurr'
      _head.lfvf_amount      as LfvfAmount,
      _head.exr_exp          as ExrExp,
      _head.for_curr         as ForCurr,
      _head.sion_no          as SionNo,
      _head.imp_re_date      as ImpReDate,
      _head.exp_re_date      as ExpReDate,
      _head.val_add          as ValAdd,
      _head.ds_curr          as DsCurr,
      @Semantics.amount.currencyCode: 'DsCurr'
      _head.ds_val           as DsVal,
      _head.ds_per           as DsPer,
      _head.bond_no          as BondNo,
      _head.bond_date        as BondDate,
      @Semantics.amount.currencyCode: 'BondCurrency'
      _head.bond_amount      as BondAmount,
      _head.bond_currency    as BondCurrency,
      _head.bg_no            as BgNo,
      _head.bg_date          as BgDate,
      _head.bg_curr          as BgCurr,
      @Semantics.amount.currencyCode: 'BgCurr'
      _head.bg_amount        as BgAmount,
      _head.bg_per           as BgPer,
      _head.sum_add          as SumAdd,
      _head.status           as Status,
      _head.remark_1         as Remark1,
      _head.inrcif_curr      as InrcifCurr,
      @Semantics.amount.currencyCode: 'InrfvfCurr'
      _head.inrcif_amount    as InrcifAmount,
      _head.inrfvf_curr      as InrfvfCurr,
      @Semantics.amount.currencyCode: 'InrfvfCurr'
      _head.inrfvf_amount    as InrfvfAmount,
      _head.lcno_no          as LcnoNo,
      _head.manf_name        as ManfName,
      _head.manf_name1       as ManfName1,
      _head.manf_name2       as ManfName2,
      _head.user_input_tetx  as user_input_tetx

}
