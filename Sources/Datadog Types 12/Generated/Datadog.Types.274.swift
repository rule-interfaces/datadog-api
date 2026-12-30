public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceTemplateDataRelationshipsCreatedByUser: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MaintenanceTemplateDataRelationshipsCreatedByUserData

        public init(data: Datadog.MaintenanceTemplateDataRelationshipsCreatedByUserData) {
            self.data = data
        }
    }
}
