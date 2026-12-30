public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAgentFilteringEntry: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricFilteringEntryAttributes
        public var id: String
        public var type: Datadog.MetricAgentFilteringEntry.TypeValue

        public init(attributes: Datadog.MetricFilteringEntryAttributes, id: String, type: Datadog.MetricAgentFilteringEntry.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MetricAgentFilteringEntry.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "metric_agent_filtering_metric_names": .metricAgentFilteringMetricNames
            case "metric_agent_filtering_prefixes": .metricAgentFilteringPrefixes
            case "metric_agent_filtering_except_prefixes": .metricAgentFilteringExceptPrefixes
            case "metric_agent_filtering_except_metric_names": .metricAgentFilteringExceptMetricNames
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metricAgentFilteringMetricNames: "metric_agent_filtering_metric_names"
        case .metricAgentFilteringPrefixes: "metric_agent_filtering_prefixes"
        case .metricAgentFilteringExceptPrefixes: "metric_agent_filtering_except_prefixes"
        case .metricAgentFilteringExceptMetricNames: "metric_agent_filtering_except_metric_names"
        case .other(let value): value
        }
    }
}

extension Datadog.MetricAgentFilteringEntry {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metricAgentFilteringMetricNames
        case metricAgentFilteringPrefixes
        case metricAgentFilteringExceptPrefixes
        case metricAgentFilteringExceptMetricNames
        case other(String)
    }
}
