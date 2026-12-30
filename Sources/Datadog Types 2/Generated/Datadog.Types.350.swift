public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyDataRelationshipsStepsDataItems: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.EscalationPolicyDataRelationshipsStepsDataItems.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .steps
        }

        private init(id: String, type: Datadog.EscalationPolicyDataRelationshipsStepsDataItems.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.EscalationPolicyDataRelationshipsStepsDataItems.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EscalationPolicyDataRelationshipsStepsDataItems {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case steps
    }
}
