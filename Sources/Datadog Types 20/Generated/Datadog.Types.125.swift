public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDegradationRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateDegradationRequestDataAttributes
        public let type: Datadog.CreateDegradationRequestData.TypeValue
        public var relationships: Datadog.CreateDegradationRequestDataRelationships?

        public init(attributes: Datadog.CreateDegradationRequestDataAttributes, relationships: Datadog.CreateDegradationRequestDataRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .degradations
        }

        private init(
            attributes: Datadog.CreateDegradationRequestDataAttributes,
            type: Datadog.CreateDegradationRequestData.TypeValue,
            relationships: Datadog.CreateDegradationRequestDataRelationships?
        ) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.CreateDegradationRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateDegradationRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case degradations
    }
}
