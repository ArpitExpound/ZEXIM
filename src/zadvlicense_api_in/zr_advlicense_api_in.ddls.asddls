@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface Root View for ADVLICENSE'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_ADVLICENSE_API_IN
  as select from ZI_ADVLICENSE_API_IN

{

  key Itemid,
  key Headid_H,
      Headid,

      Impitem,
      Zcategory,
      Matnr,
      ImpitemLicno,
      Ibaseunit,
      @Semantics.quantity.unitOfMeasure: 'Ibaseunit'
      Iquatity,
      IhnsCode,
      IhnsDesc,
      ImpCurr,
      @Semantics.amount.currencyCode: 'ImpCurr'
      ImpAmount,
      ImpamdCurr,
      @Semantics.amount.currencyCode: 'ImpamdCurr'
      ImpamdAmount,
      Expitem,
      ExpitemLicno,
      Ebaseunit,
      @Semantics.quantity.unitOfMeasure: 'Ebaseunit'
      Equatity,
      EhnsCode,
      EmpCurr,
      @Semantics.amount.currencyCode: 'EmpCurr'
      EmpAmount,
      EmpamdCurr,
      @Semantics.amount.currencyCode: 'EmpamdCurr'
      EmpamdAmount,
      Remark2,
      ImpinrCurr,
      @Semantics.amount.currencyCode: 'ImpinrCurr'
      ImpinrAmount,
      ImpinramdCurr,
      @Semantics.amount.currencyCode: 'ImpinramdCurr'
      ImpinramdAmount,
      EmpinrCurr,
      @Semantics.amount.currencyCode: 'EmpinrCurr'
      EmpinrAmount,
      EmpinramdCurr,
      @Semantics.amount.currencyCode: 'EmpinramdCurr'
      EmpinramdAmount,
      user_input_tetx2,
      //      Headid_H,
      Zcategory_H,
      SystemNo,
      FileNo,
      AdvNo,
      AdvDate,
      ImpDate,
      ExpDate,
      Por,
      LcnoDate,
      LcDate,
      LcifCurr,
      @Semantics.amount.currencyCode: 'LcifCurr'
      LcifAmount,
      ExrImp,
      LfvfCurr,
      @Semantics.amount.currencyCode: 'LfvfCurr'
      LfvfAmount,
      ExrExp,
      ForCurr,
      SionNo,
      ImpReDate,
      ExpReDate,
      ValAdd,
      DsCurr,
      @Semantics.amount.currencyCode: 'DsCurr'
      DsVal,
      DsPer,
      BondNo,
      BondDate,
      @Semantics.amount.currencyCode: 'BondCurrency'
      BondAmount,
      BondCurrency,
      BgNo,
      BgDate,
      BgCurr,
      @Semantics.amount.currencyCode: 'BgCurr'
      BgAmount,
      BgPer,
      SumAdd,
      Status,
      Remark1,
      InrcifCurr,
      @Semantics.amount.currencyCode: 'InrfvfCurr'
      InrcifAmount,
      InrfvfCurr,
      @Semantics.amount.currencyCode: 'InrfvfCurr'
      InrfvfAmount,
      LcnoNo,
      ManfName,
      ManfName1,
      ManfName2,
      user_input_tetx

}
