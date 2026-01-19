@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Adv License Item View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zI_advlic_ITEM
  as select from ztt_advlic_item
  association        to parent zI_advlic_head as _ADV_HEAD on $projection.Headid = _ADV_HEAD.Headid
 // association [0..1] to I_ProductText         as _Text     on $projection.matnr = _Text.Product

{
  key itemid           as Itemid,
      headid           as Headid,
      impitem          as Impitem,
      zcategory        as zcategory,
      matnr            as matnr,

      impitem_licno    as ImpitemLicno,
      ibaseunit        as Ibaseunit,
      @Semantics.quantity.unitOfMeasure : 'ibaseunit'
      iquatity         as Iquatity,
      ihns_code        as IhnsCode,
      ihns_desc        as ihns_desc,
      imp_curr         as ImpCurr,
      @Semantics.amount.currencyCode : 'ImpCurr'
      imp_amount       as ImpAmount,
      impamd_curr      as ImpamdCurr,
      @Semantics.amount.currencyCode : 'ImpamdCurr'
      impamd_amount    as ImpamdAmount,
      expitem          as Expitem,
      expitem_licno    as ExpitemLicno,
      ebaseunit        as Ebaseunit,
      @Semantics.quantity.unitOfMeasure : 'Ebaseunit'
      equatity         as Equatity,
      ehns_code        as EhnsCode,
      emp_curr         as EmpCurr,
      @Semantics.amount.currencyCode : 'EmpCurr'
      emp_amount       as EmpAmount,
      empamd_curr      as EmpamdCurr,
      @Semantics.amount.currencyCode : 'EmpamdCurr'
      empamd_amount    as EmpamdAmount,
      remark_2         as Remark2,
      //Added below fields by rutikk 27.01.2025
      impinr_curr      as impinr_curr,
      @Semantics.amount.currencyCode : 'impinr_curr'
      impinr_amount    as impinr_amount,
      impinramd_curr   as impinramd_curr,
      @Semantics.amount.currencyCode : 'impinramd_curr'
      impinramd_amount as impinramd_amount,
      empinr_curr      as empinr_curr,
      @Semantics.amount.currencyCode : 'empinr_curr'
      empinr_amount    as empinr_amount,
      empinramd_curr   as empinramd_curr,
      @Semantics.amount.currencyCode : 'empinramd_curr'
      empinramd_amount as empinramd_amount,
      exem_material_r  as exem_material_r,
      created_by       as CreatedBy,
      created_at       as CreatedAt,
      last_changed_by  as LastChangedBy,
      last_changed_at  as LastChangedAt,
      //_Text.ProductName,

      _ADV_HEAD
    //  _Text
}
