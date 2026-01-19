@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface Root View for COO/FTA API'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity ZI_ROOT_COO_API_IN
  as select from ZI_COO_API_IN

{

  key       Id,
  key       Itemid,
            Type,
            SystemNo,
            FtaCerNo,
            FtaCerDat,
            SuppCode,
            SuppName,
            SuppCountry,
            CustCode,
            CustName,
            CustCountry,
            @Semantics.amount.currencyCode: 'DutySaveCurr'
            DutySaveInr,
            DutySaveCurr,
            DutySavePer,
            Status,
            Remark1,
            user_input_tetx,

            Type_ITEM,
            HeaderId,
            Product,
            @Semantics.quantity.unitOfMeasure: 'Baseunit'
            Quantity,
            Baseunit,
            HsnCode,
            Remark2,
            user_input_tetx2

}
