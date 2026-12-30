public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceTemplateDataRelationships: Hashable, Sendable, JSON.Coded {
        public var createdByUser: Datadog.MaintenanceTemplateDataRelationshipsCreatedByUser?
        public var lastModifiedByUser: Datadog.MaintenanceTemplateDataRelationshipsLastModifiedByUser?
        public var statusPage: Datadog.MaintenanceTemplateDataRelationshipsStatusPage?

        public init(
            createdByUser: Datadog.MaintenanceTemplateDataRelationshipsCreatedByUser? = nil,
            lastModifiedByUser: Datadog.MaintenanceTemplateDataRelationshipsLastModifiedByUser? = nil,
            statusPage: Datadog.MaintenanceTemplateDataRelationshipsStatusPage? = nil
        ) {
            self.createdByUser = createdByUser
            self.lastModifiedByUser = lastModifiedByUser
            self.statusPage = statusPage
        }
    }
}
