@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consuption View For COO API'
@Metadata.allowExtensions: true
define root view entity ZC_COO_API_IN
  provider contract transactional_query
  as projection on ZI_ROOT_COO_API_IN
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
            DutySaveInr,
            DutySaveCurr,
            DutySavePer,
            Status,
            Remark1,
            user_input_tetx,
            //            Itemid,
            Type_ITEM,
            HeaderId,
            Product,
            Quantity,
            Baseunit,
            HsnCode,
            Remark2,
            user_input_tetx2
}
