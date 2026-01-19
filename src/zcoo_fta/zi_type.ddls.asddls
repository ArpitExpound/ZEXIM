@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for Type'
@ObjectModel.resultSet.sizeCategory: #XS
define view entity ZI_TYPE
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name:'ZDO_TYPE' )
{
  key domain_name,
  key value_position,
  key language,
      @UI.textArrangement: #TEXT_ONLY
      @UI.lineItem: [{importance: #HIGH  }]
      value_low,
      text

}
