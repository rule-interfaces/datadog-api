import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAllTags: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MetricAllTags.TypeValue.metrics)
        public let type: Datadog.MetricAllTags.TypeValue
        public var attributes: Datadog.MetricAllTagsAttributes?
        public var id: String?

        public init(attributes: Datadog.MetricAllTagsAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .metrics
        }

        private init(type: Datadog.MetricAllTags.TypeValue, attributes: Datadog.MetricAllTagsAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.MetricAllTags.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricAllTags {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metrics
    }
}
