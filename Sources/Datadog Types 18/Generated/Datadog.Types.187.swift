public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceDataRelationships: Hashable, Sendable, JSON.Coded {
        public var createdByUser: Datadog.MaintenanceDataRelationshipsCreatedByUser?
        public var lastModifiedByUser: Datadog.MaintenanceDataRelationshipsLastModifiedByUser?
        public var statusPage: Datadog.MaintenanceDataRelationshipsStatusPage?
        public var template: Datadog.MaintenanceDataRelationshipsTemplate?

        public init(
            createdByUser: Datadog.MaintenanceDataRelationshipsCreatedByUser? = nil,
            lastModifiedByUser: Datadog.MaintenanceDataRelationshipsLastModifiedByUser? = nil,
            statusPage: Datadog.MaintenanceDataRelationshipsStatusPage? = nil,
            template: Datadog.MaintenanceDataRelationshipsTemplate? = nil
        ) {
            self.createdByUser = createdByUser
            self.lastModifiedByUser = lastModifiedByUser
            self.statusPage = statusPage
            self.template = template
        }
    }
}
