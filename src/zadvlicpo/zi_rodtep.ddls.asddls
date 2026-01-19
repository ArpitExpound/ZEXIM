@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'RODTEP Projection View'
@Metadata.allowExtensions: true
define view entity ZI_RODTEP 
as projection on zr_RODTEP
{
    key Itemid,
    key purchaseorder as purchaseorder,
    key purchaseorderitem,
    Headid,
    @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasureStdVH', element: 'UnitOfMeasure' } }]                
    @EndUserText.label: 'Invoice Unit'    
    Invunit,
     @Semantics.quantity.unitOfMeasure : 'invunit'
    @EndUserText.label: 'Invoice Quantity'     
    Invqty,
    @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]                         
    @EndUserText.label: 'Invoice Currency'        
    Invcurr,   
    @Semantics.amount.currencyCode : 'invcurr'
    @EndUserText.label: 'Invoice Amount'        
    Invamt,
    @EndUserText.label: 'RodTep Escript No'
//    @Consumption.valueHelpDefinition: [{ entity: { name:'ZC_RODTEP_HEADER', element: 'RodtepEcsno'  } }]        
    @Consumption.valueHelpDefinition: [{ entity: { name:'ZC_RODTEP_VH', element: 'RodtepEcsno'  } }]            
    AdvNo,
    @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasureStdVH', element: 'UnitOfMeasure' } }]            
    @EndUserText.label: 'Unit'    
    Advunit,
    @Semantics.quantity.unitOfMeasure : 'advunit'
    @EndUserText.label: 'Quantity'    
    Advqty,
    @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]                            
    @EndUserText.label: 'Currency'    
    Advcurr,
    @Semantics.amount.currencyCode : 'advcurr'
    @EndUserText.label: 'Amount'    
    Advamt,
    /* Associations */
    _ADV_HEAD : redirected to parent zi_advlicpo_head
}
