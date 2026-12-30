public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBackfilledDegradationRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreateBackfilledDegradationRequestData.TypeValue
        public var attributes: Datadog.CreateBackfilledDegradationRequestDataAttributes?
        public var relationships: Datadog.CreateBackfilledDegradationRequestDataRelationships?

        public init(attributes: Datadog.CreateBackfilledDegradationRequestDataAttributes? = nil, relationships: Datadog.CreateBackfilledDegradationRequestDataRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .degradations
        }

        private init(
            type: Datadog.CreateBackfilledDegradationRequestData.TypeValue,
            attributes: Datadog.CreateBackfilledDegradationRequestDataAttributes?,
            relationships: Datadog.CreateBackfilledDegradationRequestDataRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.CreateBackfilledDegradationRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateBackfilledDegradationRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case degradations
    }
}
