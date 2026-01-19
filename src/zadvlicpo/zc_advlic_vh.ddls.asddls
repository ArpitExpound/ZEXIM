@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Adv. License Value Help View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZC_ADVLIC_VH as select from ztt_advlic_item1
association [1] to ztt_advlic_head1 as _head on $projection.Headid =  _head.headid
association [1] to zI_advlic_head1  as _Rhead on  $projection.Headid =  _Rhead.Headid

{
    key itemid as Itemid,
    headid as Headid,
    impitem as Impitem,
    zcategory as Zcategory,
    matnr as Matnr,
    impitem_licno as ImpitemLicno,
    ibaseunit as Ibaseunit,
    @Semantics.quantity.unitOfMeasure : 'ibaseunit'
    iquatity as Iquatity,
    ihns_code as IhnsCode,
    ihns_desc as IhnsDesc,
    imp_curr as ImpCurr,
    @Semantics.amount.currencyCode : 'ImpCurr'
    imp_amount as ImpAmount,
    @Semantics.amount.currencyCode : 'ImpCurr'
    impinr_amount,
    @Semantics.amount.currencyCode : 'ImpCurr'
    impamd_amount,
    @Semantics.amount.currencyCode : 'ImpCurr'
    impinramd_amount,
    remark_2 as Remark2,
    _head.system_no as SystemNo,
    _head.file_no as FileNo,
    _head.adv_no as AdvNo,
    _head.adv_date as AdvDate,
    _head.imp_date as ImpDate,
    _head.exp_date as ExpDate,
    _head.por as Por,
    _head.lcno_date as LcnoDate,
    _head.lc_date as LcDate,
    _head.lcif_curr as LcifCurr,
    @Semantics.amount.currencyCode : 'LcifCurr'
    _head.lcif_amount as LcifAmount,
    @Semantics.amount.currencyCode : 'LcifCurr'
    _head.inrcif_amount as InrcifAmount,
    _head.exr_imp as ExrImp,
    _head.exr_exp as ExrExp,
    _head.lfvf_curr as LfvfCurr,
    @Semantics.amount.currencyCode : 'LcifCurr'
    _head.lfvf_amount as LfvfAmount,
    
    _head.for_curr as ForCurr,
    _head.sion_no as SionNo,
    _head.imp_re_date as ImpReDate,
    _head.exp_re_date as ExpReDate,
    _head.val_add as ValAdd,
    _head.ds_curr as DsCurr,
    @Semantics.amount.currencyCode : 'LcifCurr'
    _head.ds_val as DsVal,
    _head.ds_per as DsPer,
    _head.bond_no as BondNo,
    _head.bond_date as BondDate,
    @Semantics.amount.currencyCode : 'LcifCurr'
    _head.bond_amount as BondAmount,
    _head.bond_currency as BondCurrency,
    _head.bg_no as BgNo,
    _head.bg_date as BgDate,
    _head.bg_curr as BgCurr,
    @Semantics.amount.currencyCode : 'LcifCurr'
    _head.bg_amount as BgAmount,
    _head.bg_per as BgPer,
    _head.sum_add as SumAdd,
    _head.status as Status,
    _head.remark_1 as Remark1,
    _head.inrcif_curr as InrcifCurr,
    
    _head.inrfvf_curr as InrfvfCurr,
    @Semantics.amount.currencyCode : 'LcifCurr'
    _head.inrfvf_amount as InrfvfAmount,
    _head.lcno_no as LcnoNo,
    _head.manf_name as ManfName,
    _head.manf_name1 as ManfName1,
    _head.manf_name2 as ManfName2,
    @Semantics.amount.currencyCode : 'LcifCurr'
    _Rhead.advbal,
    
   
    
    _head
    
} where ztt_advlic_item1.zcategory = 'IMPORT' and _head.status <> 'Close'
