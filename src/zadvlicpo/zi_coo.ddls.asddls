@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'coo Projection View'
@Metadata.allowExtensions: true
define view entity zi_coo 
as projection on zr_coo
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
    @EndUserText.label: 'FTA Certificate No'
//    @Consumption.valueHelpDefinition: [{ entity: { name:'ZC_COO_FTA_HEAD', element: 'FtaCerNo'  } }]        
    @Consumption.valueHelpDefinition: [{ entity: { name:'ZC_COO_VH', element: 'FtaCerNo'  },
    additionalBinding: [{ localElement: 'material',element: 'Product' }] }]            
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
    @EndUserText.label: 'Currency'    
    Advcurr,
    @Semantics.amount.currencyCode : 'advcurr'
    @EndUserText.label: 'Amount'    
    Advamt,
    /* Associations */
    _ADV_HEAD : redirected to parent zi_advlicpo_head
}
