public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateComponentRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateComponentRequestDataAttributes
        public let type: Datadog.CreateComponentRequestData.TypeValue
        public var relationships: Datadog.CreateComponentRequestDataRelationships?

        public init(attributes: Datadog.CreateComponentRequestDataAttributes, relationships: Datadog.CreateComponentRequestDataRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .components
        }

        private init(attributes: Datadog.CreateComponentRequestDataAttributes, type: Datadog.CreateComponentRequestData.TypeValue, relationships: Datadog.CreateComponentRequestDataRelationships?) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.CreateComponentRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateComponentRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case components
    }
}
