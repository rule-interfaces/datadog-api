public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.EscalationPolicyData.TypeValue
        public var attributes: Datadog.EscalationPolicyDataAttributes?
        public var id: String?
        public var relationships: Datadog.EscalationPolicyDataRelationships?

        public init(attributes: Datadog.EscalationPolicyDataAttributes? = nil, id: String? = nil, relationships: Datadog.EscalationPolicyDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .policies
        }

        private init(type: Datadog.EscalationPolicyData.TypeValue, attributes: Datadog.EscalationPolicyDataAttributes?, id: String?, relationships: Datadog.EscalationPolicyDataRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.EscalationPolicyData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EscalationPolicyData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case policies
    }
}
