public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricServerFilteringRuleCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricServerFilteringRuleCreateAttributes
        public let type: Datadog.MetricServerFilteringRuleCreateData.TypeValue

        public init(attributes: Datadog.MetricServerFilteringRuleCreateAttributes) {
            self.attributes = attributes
            self.type = .metricServerFilteringRules
        }

        private init(attributes: Datadog.MetricServerFilteringRuleCreateAttributes, type: Datadog.MetricServerFilteringRuleCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.MetricServerFilteringRuleCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricServerFilteringRuleCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricServerFilteringRules = "metric_server_filtering_rules"
    }
}
