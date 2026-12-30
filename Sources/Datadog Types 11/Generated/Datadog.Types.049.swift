public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeneratedCostTagDescription: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GeneratedCostTagDescriptionAttributes
        public var id: String
        public let type: Datadog.GeneratedCostTagDescription.TypeValue

        public init(attributes: Datadog.GeneratedCostTagDescriptionAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .costGeneratedTagDescription
        }

        private init(attributes: Datadog.GeneratedCostTagDescriptionAttributes, id: String, type: Datadog.GeneratedCostTagDescription.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GeneratedCostTagDescription.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GeneratedCostTagDescription {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case costGeneratedTagDescription = "cost_generated_tag_description"
    }
}
