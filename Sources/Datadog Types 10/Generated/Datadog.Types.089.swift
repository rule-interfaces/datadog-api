public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagDescription: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CostTagDescriptionAttributes
        public var id: String
        public let type: Datadog.CostTagDescription.TypeValue

        public init(attributes: Datadog.CostTagDescriptionAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .costTagDescription
        }

        private init(attributes: Datadog.CostTagDescriptionAttributes, id: String, type: Datadog.CostTagDescription.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CostTagDescription.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CostTagDescription {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case costTagDescription = "cost_tag_description"
    }
}
