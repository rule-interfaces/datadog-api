public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsDatadogPercentileAggregationInput: Hashable, Sendable, JSON.Coded {
        public var datadogMetricMeasure: Datadog.ExperimentsDatadogPercentileMeasureInput
        public var percentile: Double
        public var propertyFilters: [[Datadog.ExperimentsPropertyFilterInput]]?
        public var warehouseMetricMeasure: Datadog.ExperimentsNullableWarehouseMetricMeasureInput?

        public init(
            datadogMetricMeasure: Datadog.ExperimentsDatadogPercentileMeasureInput,
            percentile: Double,
            propertyFilters: [[Datadog.ExperimentsPropertyFilterInput]]? = nil,
            warehouseMetricMeasure: Datadog.ExperimentsNullableWarehouseMetricMeasureInput? = nil
        ) {
            self.datadogMetricMeasure = datadogMetricMeasure
            self.percentile = percentile
            self.propertyFilters = propertyFilters
            self.warehouseMetricMeasure = warehouseMetricMeasure
        }
    }
}
