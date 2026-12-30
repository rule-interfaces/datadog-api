public import Datadog_Types_1
public import Datadog_Types_2
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyStep: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.EscalationPolicyStep.TypeValue
        public var attributes: Datadog.EscalationPolicyStepAttributes?
        public var id: String?
        public var relationships: Datadog.EscalationPolicyStepRelationships?

        public init(attributes: Datadog.EscalationPolicyStepAttributes? = nil, id: String? = nil, relationships: Datadog.EscalationPolicyStepRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .steps
        }

        private init(type: Datadog.EscalationPolicyStep.TypeValue, attributes: Datadog.EscalationPolicyStepAttributes?, id: String?, relationships: Datadog.EscalationPolicyStepRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.EscalationPolicyStep.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EscalationPolicyStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case steps
    }
}
