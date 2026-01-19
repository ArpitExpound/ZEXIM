@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ADV Lic New F4'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZC_ADVLIC_VH1
  as select from    ztt_advlic_item1
  //association [1] to ztt_advlic_head as _head on $projection.Headid =  _head.headid
  //association [1] to zI_advlic_head  as _Rhead on  $projection.Headid =  _Rhead.Headid
  //association TO ZC_ADVLC_AVABAL_V AS _AVLBAL ON _head.adv_no = _AVLBAL.adv_no

    left outer join ztt_advlic_head1   as _head   on ztt_advlic_item1.headid = _head.headid
  //    left outer join zI_advlic_head    as _Rhead  on ztt_advlic_item.headid = _Rhead.Headid
    left outer join ZC_ADVLC_AVABAL_V as _AVLBAL on _head.adv_no = _AVLBAL.adv_no
{
  key ztt_advlic_item1.itemid         as Itemid,
      ztt_advlic_item1.headid         as Headid,
      ztt_advlic_item1.impitem        as Impitem,
      ztt_advlic_item1.zcategory      as Zcategory,
      ztt_advlic_item1.matnr          as Matnr,
      ztt_advlic_item1.impitem_licno  as ImpitemLicno,
      ztt_advlic_item1.ibaseunit      as Ibaseunit,
      @Semantics.quantity.unitOfMeasure : 'ibaseunit'
      ztt_advlic_item1.iquatity       as Iquatity,
      ztt_advlic_item1.ihns_code      as IhnsCode,
      ztt_advlic_item1.ihns_desc      as IhnsDesc,
      ztt_advlic_item1.imp_curr       as ImpCurr,
      @Semantics.amount.currencyCode : 'ImpCurr'
      ztt_advlic_item1.imp_amount     as ImpAmount,
      @Semantics.amount.currencyCode : 'ImpCurr'
      ztt_advlic_item1.impinr_amount,
      @Semantics.amount.currencyCode : 'ImpCurr'
      ztt_advlic_item1.impamd_amount,
      @Semantics.amount.currencyCode : 'ImpCurr'
      ztt_advlic_item1.impinramd_amount,
      @Semantics.amount.currencyCode : 'ImpCurr'
      @EndUserText.label: 'Available Balance'

      case when _AVLBAL.AVAL_BALANCE is not initial
      then ( _head.inrcif_amount - _AVLBAL.AVAL_BALANCE )
      else   _head.inrcif_amount end as advbal,
      @Semantics.quantity.unitOfMeasure : 'ibaseunit'      
      case when _AVLBAL.avl_qty is not initial then ( ztt_advlic_item1.iquatity - _AVLBAL.avl_qty )
      else ztt_advlic_item1.iquatity end as avl_qty,

      //      _Rhead.advbal,
      ztt_advlic_item1.remark_2       as Remark2,
      _head.system_no                as SystemNo,
      _head.file_no                  as FileNo,
      _head.adv_no                   as AdvNo,
      _head.adv_date                 as AdvDate,
      _head.imp_date                 as ImpDate,
      _head.exp_date                 as ExpDate,
      _head.por                      as Por,
      _head.lcno_date                as LcnoDate,
      _head.lc_date                  as LcDate,
      _head.lcif_curr                as LcifCurr,
      @Semantics.amount.currencyCode : 'LcifCurr'
      _head.lcif_amount              as LcifAmount,
      @Semantics.amount.currencyCode : 'LcifCurr'
      _head.inrcif_amount            as InrcifAmount,
      _head.exr_imp                  as ExrImp,
      _head.exr_exp                  as ExrExp,
      _head.lfvf_curr                as LfvfCurr,
      @Semantics.amount.currencyCode : 'LcifCurr'
      _head.lfvf_amount              as LfvfAmount,

      _head.for_curr                 as ForCurr,
      _head.sion_no                  as SionNo,
      _head.imp_re_date              as ImpReDate,
      _head.exp_re_date              as ExpReDate,
      _head.val_add                  as ValAdd,
      _head.ds_curr                  as DsCurr,
      @Semantics.amount.currencyCode : 'LcifCurr'
      _head.ds_val                   as DsVal,
      _head.ds_per                   as DsPer,
      _head.bond_no                  as BondNo,
      _head.bond_date                as BondDate,
      @Semantics.amount.currencyCode : 'LcifCurr'
      _head.bond_amount              as BondAmount,
      _head.bond_currency            as BondCurrency,
      _head.bg_no                    as BgNo,
      _head.bg_date                  as BgDate,
      _head.bg_curr                  as BgCurr,
      @Semantics.amount.currencyCode : 'LcifCurr'
      _head.bg_amount                as BgAmount,
      _head.bg_per                   as BgPer,
      _head.sum_add                  as SumAdd,
      _head.status                   as Status,
      _head.remark_1                 as Remark1,
      _head.inrcif_curr              as InrcifCurr,

      _head.inrfvf_curr              as InrfvfCurr,
      @Semantics.amount.currencyCode : 'LcifCurr'
      _head.inrfvf_amount            as InrfvfAmount,
      _head.lcno_no                  as LcnoNo,
      _head.manf_name                as ManfName,
      _head.manf_name1               as ManfName1,
      _head.manf_name2               as ManfName2



      //    _head

}
where
      ztt_advlic_item1.zcategory =  'IMPORT'
  and _head.status              <> 'Close'
