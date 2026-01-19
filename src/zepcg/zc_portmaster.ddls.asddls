@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consuption Root View For Port master'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true

@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}

define root view entity ZC_PORTMASTER
  as select from ztt_portmaster // ZI_PORTMASTER

{

      @EndUserText.label: 'Id'
  key id,
      @EndUserText.label: 'Port Name'
      text
}
