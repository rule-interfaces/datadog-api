public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceTemplateDataRelationshipsStatusPage: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MaintenanceTemplateDataRelationshipsStatusPageData

        public init(data: Datadog.MaintenanceTemplateDataRelationshipsStatusPageData) {
            self.data = data
        }
    }
}
