public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBackfilledMaintenanceRequestDataRelationships: Hashable, Sendable, JSON.Coded {
        public var template: Datadog.CreateBackfilledMaintenanceRequestDataRelationshipsTemplate?

        public init(template: Datadog.CreateBackfilledMaintenanceRequestDataRelationshipsTemplate? = nil) {
            self.template = template
        }
    }
}
