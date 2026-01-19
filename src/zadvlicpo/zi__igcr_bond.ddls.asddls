@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'IGCR Bond Projection View'
@Metadata.allowExtensions: true
define view entity zi__igcr_bond
  as projection on zr_igcr_bond
{
  key Itemid,
  key purchaseorder as purchaseorder,
  key purchaseorderitem,
      Headid,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasureStdVH', element: 'UnitOfMeasure' } }]
      @EndUserText.label: 'Invoice Unit'
      Invunit,
      @EndUserText.label: 'Material'
      MATERIAL,
      @Semantics.quantity.unitOfMeasure : 'invunit'
      @EndUserText.label: 'Invoice Quantity'
      Invqty,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Invoice Currency'
      Invcurr,
      @Semantics.amount.currencyCode : 'invcurr'
      @EndUserText.label: 'Invoice Amount'
      Invamt,
      @EndUserText.label: 'Bond No'
      //    @Consumption.valueHelpDefinition: [{ entity: { name:'ZC_IGCRBOND_HEAD', element: 'BondNo'  } }]       ZC_IGCR_BOND_VH
      //      @Consumption.valueHelpDefinition: [{ entity: { name:'ZC_IGCR_BOND_VH', element: 'BondNo'  },

      @Consumption.valueHelpDefinition: [
        { entity: { name: 'ZC_IGCR_BOND_VH', element: 'BondNo' },
          additionalBinding: [
            { localElement: 'MATERIAL', parameter: 'Matnr' }
          ]
        }
      ]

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
