@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root view for IGCR BOND API IN'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_IGCR_API_IN
  as select from ZI_IGCR_API_IN
{
  key       Itemid,
  key       Id,
            HeaderId,
            LineItem,
            Matnr,
            Maktx,
            @Semantics.quantity.unitOfMeasure: 'Baseunit'
            Quatity,
            Baseunit,
            HnsCode,
            hns_desc,
            MaterialRate,
            @Semantics.amount.currencyCode : 'AssessableWaerk'
            AssessableValue,
            AssessableWaerk,
            @Semantics.amount.currencyCode : 'BasicWaerk'
            BasicSws,
            BasicWaerk,
            @Semantics.amount.currencyCode : 'IgstWaerk'
            Igst,
            IgstWaerk,
            @Semantics.amount.currencyCode : 'TotalDutyWaerk'
            TotalDuty,
            TotalDutyWaerk,
            Remark2,
            user_input_tetx2,


            SystemNo,
            FileNo,
            BondNo,
            BondDate,
            @Semantics.amount.currencyCode: 'BondCurrency'
            BondAmount,
            BondCurrency,
            ExRate,
            BgPerct,
            @Semantics.amount.currencyCode: 'BgCurrency'
            BgAmount,
            BgCurrency,
            BgPortCode,
            BondExpDate,
            @Semantics.quantity.unitOfMeasure: 'AmendmentQtyUnit'
            AmendmentQty,
            AmendmentQtyUnit,
            AmendmentDate,
            Status,
            Criticality,
            Remark1,
            user_input_tetx,
            @Semantics.amount.currencyCode: 'BgCurrency'
            BAL_AMT,
            _IGCRBOND_ITEM

}
