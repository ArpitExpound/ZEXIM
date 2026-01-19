@AccessControl.authorizationCheck: #NOT_ALLOWED
@EndUserText.label: 'Consuption View For IGCR API'
@ObjectModel.modelingPattern: #ANALYTICAL_QUERY
@ObjectModel.supportedCapabilities: [#ANALYTICAL_QUERY]
define root view entity ZC_IGCR_API_IN
  provider contract transactional_query
  as projection on ZR_IGCR_API_IN
{
  key       Itemid,
  key       Id,
            HeaderId,
            LineItem,
            Matnr,
            Maktx,
            Quatity,
            Baseunit,
            HnsCode,
            hns_desc,
            MaterialRate,
            AssessableValue,
            AssessableWaerk,
            BasicSws,
            BasicWaerk,
            Igst,
            IgstWaerk,
            TotalDuty,
            TotalDutyWaerk,
            Remark2,
            user_input_tetx2,
            //      Id,
            SystemNo,
            FileNo,
            BondNo,
            BondDate,
            BondAmount,
            BondCurrency,
            ExRate,
            BgPerct,
            BgAmount,
            BgCurrency,
            BgPortCode,
            BondExpDate,
            AmendmentQty,
            AmendmentQtyUnit,
            AmendmentDate,
            Status,
            Criticality,
            Remark1,
            user_input_tetx,
            BAL_AMT


}
