public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyListItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.EscalationPolicyListItem.TypeValue
        public var attributes: Datadog.EscalationPolicyDataAttributes?
        public var relationships: Datadog.EscalationPolicyDataRelationships?

        public init(id: String, attributes: Datadog.EscalationPolicyDataAttributes? = nil, relationships: Datadog.EscalationPolicyDataRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .policies
        }

        private init(id: String, type: Datadog.EscalationPolicyListItem.TypeValue, attributes: Datadog.EscalationPolicyDataAttributes?, relationships: Datadog.EscalationPolicyDataRelationships?) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.EscalationPolicyListItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EscalationPolicyListItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case policies
    }
}
