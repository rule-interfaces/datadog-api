public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamOnCallRespondersDataRelationshipsEscalationsDataItems: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.TeamOnCallRespondersDataRelationshipsEscalationsDataItems.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .escalationPolicySteps
        }

        private init(id: String, type: Datadog.TeamOnCallRespondersDataRelationshipsEscalationsDataItems.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TeamOnCallRespondersDataRelationshipsEscalationsDataItems.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamOnCallRespondersDataRelationshipsEscalationsDataItems {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case escalationPolicySteps = "escalation_policy_steps"
    }
}
