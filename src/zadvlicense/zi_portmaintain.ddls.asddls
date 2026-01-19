@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'portmaintain'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZI_PORTMAINTAIN 
as select from ztt_portmaintain

{
    key headid as Headid,
    zport as Zport
    
}
