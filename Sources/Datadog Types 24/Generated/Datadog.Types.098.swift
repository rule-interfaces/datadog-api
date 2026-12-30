public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EscalationPolicyCreateRequestDataAttributes
        public let type: Datadog.EscalationPolicyCreateRequestData.TypeValue
        public var relationships: Datadog.EscalationPolicyCreateRequestDataRelationships?

        public init(attributes: Datadog.EscalationPolicyCreateRequestDataAttributes, relationships: Datadog.EscalationPolicyCreateRequestDataRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .policies
        }

        private init(
            attributes: Datadog.EscalationPolicyCreateRequestDataAttributes,
            type: Datadog.EscalationPolicyCreateRequestData.TypeValue,
            relationships: Datadog.EscalationPolicyCreateRequestDataRelationships?
        ) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.EscalationPolicyCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EscalationPolicyCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case policies
    }
}
