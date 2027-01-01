public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMetricV2DTODataAttributesNumeratorAggregation: Hashable, Sendable, JSON.Coded {
        public var agingThresholdDays: Int64?
        public var datadogMetricMeasure: Datadog.ExperimentsMetricV2DTODataAttributesPercentileAggregationDatadogMetricMeasure?
        public var enableAgingSubjectFilter: Bool?
        public var operation: String?
        public var pipelineColumnSuffix: String?
        public var propertyFilters: [[Datadog.ExperimentsMetricPropertyFilter]]?
        public var thresholdAggregationType: String?
        public var thresholdBreachValue: Double?
        public var thresholdComparisonOperator: String?
        public var thresholdTimeframeDimension: String?
        public var thresholdTimeframeValue: Double?
        public var timeframeEndValue: Double?
        public var timeframeStartValue: Double?
        public var timeframeUnit: String?
        public var warehouseMetricMeasure: Datadog.ExperimentsMetricV2DTODataAttributesPercentileAggregationWarehouseMetricMeasure?
        public var winsorLowerFixedValue: Double?
        public var winsorLowerPercentile: Double?
        public var winsorUpperFixedValue: Double?
        public var winsorUpperPercentile: Double?
        public var winsorizationStrategy: String?

        public init(
            agingThresholdDays: Int64? = nil,
            datadogMetricMeasure: Datadog.ExperimentsMetricV2DTODataAttributesPercentileAggregationDatadogMetricMeasure? = nil,
            enableAgingSubjectFilter: Bool? = nil,
            operation: String? = nil,
            pipelineColumnSuffix: String? = nil,
            propertyFilters: [[Datadog.ExperimentsMetricPropertyFilter]]? = nil,
            thresholdAggregationType: String? = nil,
            thresholdBreachValue: Double? = nil,
            thresholdComparisonOperator: String? = nil,
            thresholdTimeframeDimension: String? = nil,
            thresholdTimeframeValue: Double? = nil,
            timeframeEndValue: Double? = nil,
            timeframeStartValue: Double? = nil,
            timeframeUnit: String? = nil,
            warehouseMetricMeasure: Datadog.ExperimentsMetricV2DTODataAttributesPercentileAggregationWarehouseMetricMeasure? = nil,
            winsorLowerFixedValue: Double? = nil,
            winsorLowerPercentile: Double? = nil,
            winsorUpperFixedValue: Double? = nil,
            winsorUpperPercentile: Double? = nil,
            winsorizationStrategy: String? = nil
        ) {
            self.agingThresholdDays = agingThresholdDays
            self.datadogMetricMeasure = datadogMetricMeasure
            self.enableAgingSubjectFilter = enableAgingSubjectFilter
            self.operation = operation
            self.pipelineColumnSuffix = pipelineColumnSuffix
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
