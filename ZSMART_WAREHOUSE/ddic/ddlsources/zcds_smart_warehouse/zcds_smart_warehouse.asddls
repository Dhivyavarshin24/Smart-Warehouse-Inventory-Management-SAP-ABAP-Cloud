@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Smart Warehouse Inventory View'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZCDS_SMART_WAREHOUSE
  as select from zdbmat_master as m
    inner join zdbstock_items as s
      on m.mat_id = s.mat_id
{
  key m.mat_id                    as MaterialID,
      m.mat_name                  as MaterialName,

      sum(
        s.quantity * s.price_per_unit
      )                           as TotalStockValue
}
group by
      m.mat_id,
      m.mat_name
