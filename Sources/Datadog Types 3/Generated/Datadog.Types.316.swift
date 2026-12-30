import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeneratedMetricAttributesRelationshipData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.GeneratedMetricAttributesRelationshipData.TypeValue.generatedMetricAttributes)
        public let type: Datadog.GeneratedMetricAttributesRelationshipData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .generatedMetricAttributes
        }

        private init(type: Datadog.GeneratedMetricAttributesRelationshipData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.GeneratedMetricAttributesRelationshipData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GeneratedMetricAttributesRelationshipData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case generatedMetricAttributes = "generated_metric_attributes"
    }
}
