@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Port Master'
@Metadata.ignorePropagatedAnnotations: true

@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED }

define root view entity ZI_PORTMASTER
  as select from ztt_portmaster
  //composition of target_data_source_name as _association_name
{
  key id   as id,
      text as text
}
