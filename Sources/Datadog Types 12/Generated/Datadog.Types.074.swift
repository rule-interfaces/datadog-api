public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserDefinedRolePatchDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        public var policy: Datadog.IncidentUserDefinedRolePolicy?

        public init(description: String? = nil, name: String? = nil, policy: Datadog.IncidentUserDefinedRolePolicy? = nil) {
            self.description = description
            self.name = name
            self.policy = policy
        }
    }
}
