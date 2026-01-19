@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Type Values'
@ObjectModel.resultSet.sizeCategory: #XS
define view entity ZI_IE_TYPE as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZTYPE')
{

  key domain_name,
  key value_position,
  key language,
    @UI.textArrangement: #TEXT_ONLY
    @UI.lineItem: [{importance: #HIGH  }]
  
      value_low,
      text
    
}
