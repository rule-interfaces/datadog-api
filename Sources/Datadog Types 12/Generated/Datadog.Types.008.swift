public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentPageUUIDResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentPageUUIDDataResponse

        public init(data: Datadog.IncidentPageUUIDDataResponse) {
            self.data = data
        }
    }
}
