@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface Root View for EPCG API'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}

define root view entity ZI_ROOT_EPCG_API_OUT
  as select from ZI_EPCG_API_OUT
{

  key Id,
  key Itemid,
      SystemNo,
      FileNo,
      LicenceNo,
      IssueDate,
      ImpValidity,
      ExpValidity,
      Port,
      Lcno,
      LcDate,
      @Semantics.amount.currencyCode: 'CifCurr'
      CifValue,
      CifCurr,
      InrcifCurr,
      @Semantics.amount.currencyCode: 'InrcifCurr'
      InrcifAmnt,
      ExRateImp,
      @Semantics.amount.currencyCode: 'FobCurr'
      FobValue,
      FobCurr,
      InrfobCurr,
      @Semantics.amount.currencyCode: 'InrfobCurr'
      InrfobAmnt,
      ExRateExp,
      ForeignCurr,
      @Semantics.amount.currencyCode: 'ImpAmendmentcurr'
      ImpAmendmentvalue,
      ImpAmendmentcurr,
      @Semantics.amount.currencyCode: 'ImpinrAmendmentcurr'
      ImpinrAmendmentvalue,
      ImpinrAmendmentcurr,
      ImpRevalidation,
      @Semantics.amount.currencyCode: 'ExpAmendmentcurr'
      ExpAmendmentvalue,
      ExpAmendmentcurr,
      @Semantics.amount.currencyCode: 'ExpinrAmendmentcurr'
      ExpinrAmendmentvalue,
      ExpinrAmendmentcurr,
      ExpRevalidation,
      @Semantics.amount.currencyCode: 'DutySavedcurr'
      DutySavedvalue,
      DutySavedcurr,
      BondNo,
      BondDate,
      @Semantics.amount.currencyCode: 'BondCurrency'
      BondValue,
      BondCurrency,
      BankGuaranteeNo,
      BankGuaranteeDate,
      @Semantics.amount.currencyCode: 'BankGuaranteeCurr'
      BankGuaranteeValue,
      BankGuaranteeCurr,
      BankGuaranteePer,
      SuppManufacturersNo,
      SuppManufacturersName,
      SuppManufacturersName1,
      SuppManufacturersName2,
      SuppManufacturersAddr,
      AvrExpPerformance,
      Status,
      Remark1,
      user_input_tetx,
      //      Itemid,
      Lineitmid,
      Type,
      Matnr,
      Maktx,
      @Semantics.quantity.unitOfMeasure: 'Baseunit'
      Quatity,
      Baseunit,
      HsnCode,
      @Semantics.amount.currencyCode: 'DutySavedCurr_item'
      DutySaved,
      DutySavedCurr_item,
      CertificateNo,
      CertificateDate,
      Remark2,
      user_input_tetx2

}
