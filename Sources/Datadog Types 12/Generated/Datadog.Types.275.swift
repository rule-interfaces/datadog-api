public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceTemplateDataRelationshipsLastModifiedByUser: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MaintenanceTemplateDataRelationshipsLastModifiedByUserData

        public init(data: Datadog.MaintenanceTemplateDataRelationshipsLastModifiedByUserData) {
            self.data = data
        }
    }
}
