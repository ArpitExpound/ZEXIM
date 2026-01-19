@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Help view'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity zi_advlic_inv_sh
  as select from    ztt_advlic_item1

    inner join      ztt_advlic_head1         on ztt_advlic_item1.headid = ztt_advlic_head1.headid
    left outer join ZC_ADVLIC_AVAQ_H as _avl on _avl.adv_no = ztt_advlic_head1.adv_no
    left outer join ZC_ADVLIC_AVLQU  as _avlq on _avlq.adv_no = ztt_advlic_head1.adv_no

{

  key ztt_advlic_head1.headid                 as Headid,
  key ztt_advlic_item1.itemid                 as Itemid,

      ztt_advlic_head1.system_no              as SystemNo,
      ztt_advlic_head1.file_no                as FileNo,
      ztt_advlic_head1.adv_no                 as AdvNo,
      ztt_advlic_head1.status                 as Status,

      ztt_advlic_item1.auto_number            as itemno,

      ztt_advlic_item1.impitem                as Impitem,
      ztt_advlic_item1.zcategory              as Zcategory,
      ztt_advlic_item1.matnr                  as Matnr,
      ztt_advlic_item1.impitem_licno          as ImpitemLicno,
      ztt_advlic_item1.ibaseunit              as Ibaseunit,
      @Semantics.quantity.unitOfMeasure: 'Ibaseunit'
      ztt_advlic_item1.iquatity               as Iquatity,
      ztt_advlic_item1.ihns_code              as IhnsCode,
      ztt_advlic_item1.ihns_desc              as IhnsDesc,
      ztt_advlic_item1.imp_curr               as ImpCurr,
      @Semantics.amount.currencyCode: 'ImpCurr'
      ztt_advlic_item1.imp_amount             as ImpAmount,
      ztt_advlic_item1.impamd_curr            as ImpamdCurr,
      @Semantics.amount.currencyCode: 'ImpamdCurr'
      ztt_advlic_item1.impamd_amount          as ImpamdAmount,
      ztt_advlic_item1.impinr_curr            as ImpinrCurr,
      @Semantics.amount.currencyCode: 'ImpinrCurr'
      ztt_advlic_item1.impinr_amount          as impinramount,
      @Semantics.amount.currencyCode: 'ImpinrCurr'
      case when _avl.amt is not initial then ( ztt_advlic_item1.impinr_amount - _avl.amt )
      else ztt_advlic_item1.impinr_amount end as avai_amt,

      @Semantics.quantity.unitOfMeasure: 'Ibaseunit'
      case when _avlq.qty is not initial then ( ztt_advlic_item1.iquatity - _avlq.qty )
      else ztt_advlic_item1.iquatity end      as avai_qty


}
where
      ztt_advlic_head1.status   <> 'Close'
  and ztt_advlic_item1.imp_curr is not initial
