public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSMetricNameFilterPreviewMetric: Hashable, Sendable, JSON.Coded {
        public var cwName: String
        public var ddNames: [Datadog.AWSMetricNameFilterPreviewDDName]

        public init(cwName: String, ddNames: [Datadog.AWSMetricNameFilterPreviewDDName]) {
            self.cwName = cwName
            self.ddNames = ddNames
        }
    }
}
