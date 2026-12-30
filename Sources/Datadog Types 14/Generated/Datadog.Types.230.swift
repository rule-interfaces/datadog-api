public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleDataRelationshipsLayers: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ScheduleDataRelationshipsLayersDataItems]?

        public init(data: [Datadog.ScheduleDataRelationshipsLayersDataItems]? = nil) {
            self.data = data
        }
    }
}
