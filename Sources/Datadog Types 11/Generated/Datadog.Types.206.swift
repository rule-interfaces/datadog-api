public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsDatadogMetricAggregationInput: Hashable, Sendable, JSON.Coded {
        public var datadogMetricMeasure: Datadog.ExperimentsDatadogMetricMeasureInput
        public var operation: String
        public var agingThresholdDays: Int64?
        public var enableAgingSubjectFilter: Bool?
        public var propertyFilters: [[Datadog.ExperimentsPropertyFilterInput]]?
        public var thresholdAggregationType: String?
        public var thresholdBreachValue: Double?
        public var thresholdComparisonOperator: String?
        public var thresholdTimeframeDimension: String?
        public var thresholdTimeframeValue: Double?
        public var timeframeEndValue: Double?
        public var timeframeStartValue: Double?
        public var timeframeUnit: String?
        public var warehouseMetricMeasure: Datadog.ExperimentsNullableWarehouseMetricMeasureInput?
        public var winsorLowerFixedValue: Double?
        public var winsorLowerPercentile: Double?
        public var winsorUpperFixedValue: Double?
        public var winsorUpperPercentile: Double?
        public var winsorizationStrategy: String?

        public init(
            datadogMetricMeasure: Datadog.ExperimentsDatadogMetricMeasureInput,
            operation: String,
            agingThresholdDays: Int64? = nil,
            enableAgingSubjectFilter: Bool? = nil,
            propertyFilters: [[Datadog.ExperimentsPropertyFilterInput]]? = nil,
            thresholdAggregationType: String? = nil,
            thresholdBreachValue: Double? = nil,
            thresholdComparisonOperator: String? = nil,
            thresholdTimeframeDimension: String? = nil,
            thresholdTimeframeValue: Double? = nil,
            timeframeEndValue: Double? = nil,
            timeframeStartValue: Double? = nil,
            timeframeUnit: String? = nil,
            warehouseMetricMeasure: Datadog.ExperimentsNullableWarehouseMetricMeasureInput? = nil,
            winsorLowerFixedValue: Double? = nil,
            winsorLowerPercentile: Double? = nil,
            winsorUpperFixedValue: Double? = nil,
            winsorUpperPercentile: Double? = nil,
            winsorizationStrategy: String? = nil
        ) {
            self.datadogMetricMeasure = datadogMetricMeasure
            self.operation = operation
            self.agingThresholdDays = agingThresholdDays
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
            self.warehouseMetricMeasure = warehouseMetricMeasure
            self.winsorLowerFixedValue = winsorLowerFixedValue
            self.winsorLowerPercentile = winsorLowerPercentile
            self.winsorUpperFixedValue = winsorUpperFixedValue
            self.winsorUpperPercentile = winsorUpperPercentile
            self.winsorizationStrategy = winsorizationStrategy
        }
    }
}
