public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricServerFilteringRuleReplaceData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricServerFilteringRuleReplaceAttributes
        public var id: String
        public let type: Datadog.MetricServerFilteringRuleReplaceData.TypeValue

        public init(attributes: Datadog.MetricServerFilteringRuleReplaceAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .metricServerFilteringRules
        }

        private init(attributes: Datadog.MetricServerFilteringRuleReplaceAttributes, id: String, type: Datadog.MetricServerFilteringRuleReplaceData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MetricServerFilteringRuleReplaceData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricServerFilteringRuleReplaceData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricServerFilteringRules = "metric_server_filtering_rules"
    }
}
