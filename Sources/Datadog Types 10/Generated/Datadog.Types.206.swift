public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMaintenanceRequestDataRelationshipsTemplate: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateMaintenanceRequestDataRelationshipsTemplateData

        public init(data: Datadog.CreateMaintenanceRequestDataRelationshipsTemplateData) {
            self.data = data
        }
    }
}
