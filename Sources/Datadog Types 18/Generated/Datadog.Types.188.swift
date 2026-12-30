public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceUpdateDataRelationships: Hashable, Sendable, JSON.Coded {
        public var createdByUser: Datadog.MaintenanceUpdateDataRelationshipsUser?
        public var lastModifiedByUser: Datadog.MaintenanceUpdateDataRelationshipsUser?
        public var maintenance: Datadog.MaintenanceUpdateDataRelationshipsMaintenance?

        public init(
            createdByUser: Datadog.MaintenanceUpdateDataRelationshipsUser? = nil,
            lastModifiedByUser: Datadog.MaintenanceUpdateDataRelationshipsUser? = nil,
            maintenance: Datadog.MaintenanceUpdateDataRelationshipsMaintenance? = nil
        ) {
            self.createdByUser = createdByUser
            self.lastModifiedByUser = lastModifiedByUser
            self.maintenance = maintenance
        }
    }
}
