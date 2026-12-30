public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EscalationPolicyUpdateRequestDataAttributes
        public var id: String
        public let type: Datadog.EscalationPolicyUpdateRequestData.TypeValue
        public var relationships: Datadog.EscalationPolicyUpdateRequestDataRelationships?

        public init(attributes: Datadog.EscalationPolicyUpdateRequestDataAttributes, id: String, relationships: Datadog.EscalationPolicyUpdateRequestDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .policies
        }

        private init(
            attributes: Datadog.EscalationPolicyUpdateRequestDataAttributes,
            id: String,
            type: Datadog.EscalationPolicyUpdateRequestData.TypeValue,
            relationships: Datadog.EscalationPolicyUpdateRequestDataRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.EscalationPolicyUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EscalationPolicyUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case policies
    }
}
