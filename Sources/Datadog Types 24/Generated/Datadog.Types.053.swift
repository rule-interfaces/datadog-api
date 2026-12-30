public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserDefinedRolesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.IncidentUserDefinedRoleDataResponse]
        public var included: [Datadog.IncidentUserDefinedRoleIncludedItem]?

        public init(data: [Datadog.IncidentUserDefinedRoleDataResponse], included: [Datadog.IncidentUserDefinedRoleIncludedItem]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
