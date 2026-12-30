public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Escalation: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.Escalation.TypeValue
        public var id: String?
        public var relationships: Datadog.EscalationRelationships?

        public init(id: String? = nil, relationships: Datadog.EscalationRelationships? = nil) {
            self.id = id
            self.relationships = relationships
            self.type = .escalationPolicySteps
        }

        private init(type: Datadog.Escalation.TypeValue, id: String?, relationships: Datadog.EscalationRelationships?) {
            self.type = type
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.Escalation.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Escalation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case escalationPolicySteps = "escalation_policy_steps"
    }
}
