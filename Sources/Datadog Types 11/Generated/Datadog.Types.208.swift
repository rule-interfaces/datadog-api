public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsWarehousePercentileAggregationInput: Hashable, Sendable, JSON.Coded {
        public var percentile: Double
        public var warehouseMetricMeasure: Datadog.ExperimentsWarehouseMetricMeasure
        public var datadogMetricMeasure: Datadog.ExperimentsNullableDatadogPercentileMeasureInput?
        public var propertyFilters: [[Datadog.ExperimentsPropertyFilterInput]]?

        public init(
            percentile: Double,
            warehouseMetricMeasure: Datadog.ExperimentsWarehouseMetricMeasure,
            datadogMetricMeasure: Datadog.ExperimentsNullableDatadogPercentileMeasureInput? = nil,
            propertyFilters: [[Datadog.ExperimentsPropertyFilterInput]]? = nil
        ) {
            self.percentile = percentile
            self.warehouseMetricMeasure = warehouseMetricMeasure
            self.datadogMetricMeasure = datadogMetricMeasure
            self.propertyFilters = propertyFilters
        }
    }
}
