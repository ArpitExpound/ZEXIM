@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Status Values'
@ObjectModel.resultSet.sizeCategory: #XS
define view entity ZI_STATUS
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZSTATUS')
{
  key domain_name,
  key value_position,
  key language,
    @UI.textArrangement: #TEXT_ONLY
    @UI.lineItem: [{importance: #HIGH  }]
  
      value_low,
      text
      
}
