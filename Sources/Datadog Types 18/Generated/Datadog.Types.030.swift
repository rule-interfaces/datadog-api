public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricServerFilteringRuleUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricServerFilteringRuleUpdateAttributes
        public var id: String
        public let type: Datadog.MetricServerFilteringRuleUpdateData.TypeValue

        public init(attributes: Datadog.MetricServerFilteringRuleUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .metricServerFilteringRules
        }

        private init(attributes: Datadog.MetricServerFilteringRuleUpdateAttributes, id: String, type: Datadog.MetricServerFilteringRuleUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MetricServerFilteringRuleUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricServerFilteringRuleUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricServerFilteringRules = "metric_server_filtering_rules"
    }
}
