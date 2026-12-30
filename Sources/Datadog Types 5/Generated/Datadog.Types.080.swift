public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricServerFilteringEntryInput: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.MetricServerFilteringEntryInput.TypeValue
        public var value: String

        public init(type: Datadog.MetricServerFilteringEntryInput.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension Datadog.MetricServerFilteringEntryInput.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "metric_server_filtering_metric_names": .metricServerFilteringMetricNames
            case "metric_server_filtering_prefixes": .metricServerFilteringPrefixes
            case "metric_server_filtering_except_prefixes": .metricServerFilteringExceptPrefixes
            case "metric_server_filtering_except_metric_names": .metricServerFilteringExceptMetricNames
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metricServerFilteringMetricNames: "metric_server_filtering_metric_names"
        case .metricServerFilteringPrefixes: "metric_server_filtering_prefixes"
        case .metricServerFilteringExceptPrefixes: "metric_server_filtering_except_prefixes"
        case .metricServerFilteringExceptMetricNames: "metric_server_filtering_except_metric_names"
        case .other(let value): value
        }
    }
}

extension Datadog.MetricServerFilteringEntryInput {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metricServerFilteringMetricNames
        case metricServerFilteringPrefixes
        case metricServerFilteringExceptPrefixes
        case metricServerFilteringExceptMetricNames
        case other(String)
    }
}
