public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedOrgsRelationships: Hashable, Sendable, JSON.Coded {
        public var currentOrg: Datadog.ManagedOrgsRelationshipToOrg
        public var managedOrgs: Datadog.ManagedOrgsRelationshipToOrgs

        public init(currentOrg: Datadog.ManagedOrgsRelationshipToOrg, managedOrgs: Datadog.ManagedOrgsRelationshipToOrgs) {
            self.currentOrg = currentOrg
            self.managedOrgs = managedOrgs
        }
    }
}
