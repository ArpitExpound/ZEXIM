@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'EPCG Projection View'
@Metadata.allowExtensions: true
define view entity ZI_EPCG 
as projection on ZR_EPCG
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
    @EndUserText.label: 'EPCG Licence No'
//    @Consumption.valueHelpDefinition: [{ entity: { name:'ZC_EPCG_HEAD', element: 'LicenceNo'  } }]  
    @Consumption.valueHelpDefinition: [{ entity: { name:'ZC_EPCG_VH', element: 'LicenceNo'  },
    additionalBinding: [ { localElement: 'material',element: 'Matnr'   } ] }]              
    AdvNo,
    @EndUserText.label: 'Material No'    
    material,
    @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasureStdVH', element: 'UnitOfMeasure' } }]            
    @EndUserText.label: 'Unit'    
    Advunit,
    @Semantics.quantity.unitOfMeasure : 'advunit'
    @EndUserText.label: 'Quantity'    
    Advqty,
    @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]                            
    @EndUserText.label: 'Advance License Currency'    
    Advcurr,
    @Semantics.amount.currencyCode : 'advcurr'
    @EndUserText.label: 'Amount'    
    Advamt,
    /* Associations */
    _ADV_HEAD : redirected to parent zi_advlicpo_head
}
