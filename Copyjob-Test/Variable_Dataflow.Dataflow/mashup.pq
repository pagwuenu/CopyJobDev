[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "holidaydatacontainer_DataDestination", IsNewTarget = true], Settings = [Kind = "Manual", AllowCreation = true, ColumnSettings = [Mappings = {[SourceColumnName = "countryOrRegion", DestinationColumnName = "countryOrRegion"], [SourceColumnName = "holidayName", DestinationColumnName = "holidayName"], [SourceColumnName = "normalizeHolidayName", DestinationColumnName = "normalizeHolidayName"], [SourceColumnName = "isPaidTimeOff", DestinationColumnName = "isPaidTimeOff"], [SourceColumnName = "countryRegionCode", DestinationColumnName = "countryRegionCode"], [SourceColumnName = "date", DestinationColumnName = "date"]}], DynamicSchema = true, UpdateMethod = [Kind = "Replace"], TypeSettings = [Kind = "Table"]]]}]
shared holidaydatacontainer = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "f7ce60e2-6031-418d-8880-0d82cdd8aef1"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "bfe39d10-f587-4473-9737-927a2e1c7bc3"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "holidaydatacontainer", ItemKind = "Table"]}[Data],
  #"Filtered rows" = Table.SelectRows(#"Navigation 2", each [countryOrRegion] = Region)
in
  #"Filtered rows";
shared WorkspaceID = let
    WorkspaceId = Variable.ValueOrDefault("$(/**/dataflow-Variables/WorkspaceId)", "f7ce60e2-6031-418d-8880-0d82cdd8aef1")
in
    WorkspaceId;
shared LakehouseId = let
    LakehouseId = Variable.ValueOrDefault("$(/**/dataflow-Variables/LakehouseId)", "bfe39d10-f587-4473-9737-927a2e1c7bc3")
in
    LakehouseId;
shared Region = let
    Source = Variable.ValueOrDefault("$(/**/dataflow-Variables/Region)", "Sweden")
in
    Source;
shared holidaydatacontainer_DataDestination = let
  Pattern = Fabric.Warehouse([HierarchicalNavigation = true, CreateNavigationProperties = false]),
  Navigation_1 = Pattern{[workspaceId = "."]}[Data],
  Navigation_2 = Navigation_1{[displayName = "dataFactory_warehouse"]}[Data],
  Navigation_3 = Navigation_2{[Schema = "dbo"]}[Data],
  TableNavigation = Navigation_3{[Name = "holidaydatacontainer"]}?[Data]?
in
  TableNavigation;
