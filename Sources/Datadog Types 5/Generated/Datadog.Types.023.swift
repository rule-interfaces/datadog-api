public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationRuleMutationMeta: Hashable, Sendable, JSON.Coded {
        public var metricsWithoutConfigCount: Int64?
        public var metricsWithoutConfigMessage: String?
        public var unsupportedMetricTypeCount: Int64?
        public var unsupportedMetricTypeMessage: String?

        public init(metricsWithoutConfigCount: Int64? = nil, metricsWithoutConfigMessage: String? = nil, unsupportedMetricTypeCount: Int64? = nil, unsupportedMetricTypeMessage: String? = nil) {
            self.metricsWithoutConfigCount = metricsWithoutConfigCount
            self.metricsWithoutConfigMessage = metricsWithoutConfigMessage
            self.unsupportedMetricTypeCount = unsupportedMetricTypeCount
            self.unsupportedMetricTypeMessage = unsupportedMetricTypeMessage
        }
    }
}
