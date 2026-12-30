import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricSuggestedTagsAndAggregations: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MetricSuggestedTagsAndAggregations.TypeValue.activelyQueriedConfigurations)
        public let type: Datadog.MetricSuggestedTagsAndAggregations.TypeValue
        public var attributes: Datadog.MetricSuggestedTagsAttributes?
        public var id: String?

        public init(attributes: Datadog.MetricSuggestedTagsAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .activelyQueriedConfigurations
        }

        private init(type: Datadog.MetricSuggestedTagsAndAggregations.TypeValue, attributes: Datadog.MetricSuggestedTagsAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.MetricSuggestedTagsAndAggregations.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricSuggestedTagsAndAggregations {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case activelyQueriedConfigurations = "actively_queried_configurations"
    }
}
