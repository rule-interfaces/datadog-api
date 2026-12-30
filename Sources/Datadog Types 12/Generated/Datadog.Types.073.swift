public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserDefinedRoleDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var policy: Datadog.IncidentUserDefinedRolePolicy?

        public init(name: String, description: String? = nil, policy: Datadog.IncidentUserDefinedRolePolicy? = nil) {
            self.name = name
            self.description = description
            self.policy = policy
        }
    }
}
