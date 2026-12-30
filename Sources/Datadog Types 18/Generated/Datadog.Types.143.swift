public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchMaintenanceRequestDataRelationships: Hashable, Sendable, JSON.Coded {
        public var template: Datadog.PatchMaintenanceRequestDataRelationshipsTemplate?

        public init(template: Datadog.PatchMaintenanceRequestDataRelationshipsTemplate? = nil) {
            self.template = template
        }
    }
}
