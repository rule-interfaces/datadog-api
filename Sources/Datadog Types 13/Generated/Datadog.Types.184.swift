public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToOrganizations: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RelationshipToOrganizationData]

        public init(data: [Datadog.RelationshipToOrganizationData]) {
            self.data = data
        }
    }
}
