public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsWarehouseMetricAggregationInput: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var warehouseMetricMeasure: Datadog.ExperimentsWarehouseMetricMeasure
        public var agingThresholdDays: Int64?
        public var datadogMetricMeasure: Datadog.ExperimentsNullableDatadogMetricMeasureInput?
        public var enableAgingSubjectFilter: Bool?
        public var propertyFilters: [[Datadog.ExperimentsWarehouseFilterInput]]?
        public var thresholdAggregationType: String?
        public var thresholdBreachValue: Double?
        public var thresholdComparisonOperator: String?
        public var thresholdTimeframeDimension: String?
        public var thresholdTimeframeValue: Double?
        public var timeframeEndValue: Double?
        public var timeframeStartValue: Double?
        public var timeframeUnit: String?
        public var winsorLowerFixedValue: Double?
        public var winsorLowerPercentile: Double?
        public var winsorUpperFixedValue: Double?
        public var winsorUpperPercentile: Double?
        public var winsorizationStrategy: String?

        public init(
            operation: String,
            warehouseMetricMeasure: Datadog.ExperimentsWarehouseMetricMeasure,
            agingThresholdDays: Int64? = nil,
            datadogMetricMeasure: Datadog.ExperimentsNullableDatadogMetricMeasureInput? = nil,
            enableAgingSubjectFilter: Bool? = nil,
            propertyFilters: [[Datadog.ExperimentsWarehouseFilterInput]]? = nil,
            thresholdAggregationType: String? = nil,
            thresholdBreachValue: Double? = nil,
            thresholdComparisonOperator: String? = nil,
            thresholdTimeframeDimension: String? = nil,
            thresholdTimeframeValue: Double? = nil,
            timeframeEndValue: Double? = nil,
            timeframeStartValue: Double? = nil,
            timeframeUnit: String? = nil,
            winsorLowerFixedValue: Double? = nil,
            winsorLowerPercentile: Double? = nil,
            winsorUpperFixedValue: Double? = nil,
            winsorUpperPercentile: Double? = nil,
            winsorizationStrategy: String? = nil
        ) {
            self.operation = operation
            self.warehouseMetricMeasure = warehouseMetricMeasure
            self.agingThresholdDays = agingThresholdDays
            self.datadogMetricMeasure = datadogMetricMeasure
            self.enableAgingSubjectFilter = enableAgingSubjectFilter
            self.propertyFilters = propertyFilters
            self.thresholdAggregationType = thresholdAggregationType
            self.thresholdBreachValue = thresholdBreachValue
            self.thresholdComparisonOperator = thresholdComparisonOperator
            self.thresholdTimeframeDimension = thresholdTimeframeDimension
            self.thresholdTimeframeValue = thresholdTimeframeValue
            self.timeframeEndValue = timeframeEndValue
            self.timeframeStartValue = timeframeStartValue
            self.timeframeUnit = timeframeUnit
            self.winsorLowerFixedValue = winsorLowerFixedValue
            self.winsorLowerPercentile = winsorLowerPercentile
            self.winsorUpperFixedValue = winsorUpperFixedValue
            self.winsorUpperPercentile = winsorUpperPercentile
            self.winsorizationStrategy = winsorizationStrategy
        }
    }
}
