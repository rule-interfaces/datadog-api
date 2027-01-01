public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMetricV2DTODataAttributesPercentileAggregation: Hashable, Sendable, JSON.Coded {
        public var datadogMetricMeasure: Datadog.ExperimentsMetricV2DTODataAttributesPercentileAggregationDatadogMetricMeasure?
        public var percentile: Double?
        public var pipelineColumnSuffix: String?
        public var propertyFilters: [[Datadog.ExperimentsMetricPropertyFilter]]?
        public var warehouseMetricMeasure: Datadog.ExperimentsMetricV2DTODataAttributesPercentileAggregationWarehouseMetricMeasure?

        public init(
            datadogMetricMeasure: Datadog.ExperimentsMetricV2DTODataAttributesPercentileAggregationDatadogMetricMeasure? = nil,
            percentile: Double? = nil,
            pipelineColumnSuffix: String? = nil,
            propertyFilters: [[Datadog.ExperimentsMetricPropertyFilter]]? = nil,
            warehouseMetricMeasure: Datadog.ExperimentsMetricV2DTODataAttributesPercentileAggregationWarehouseMetricMeasure? = nil
        ) {
            self.datadogMetricMeasure = datadogMetricMeasure
            self.percentile = percentile
            self.pipelineColumnSuffix = pipelineColumnSuffix
            self.propertyFilters = propertyFilters
            self.warehouseMetricMeasure = warehouseMetricMeasure
        }
    }
}
