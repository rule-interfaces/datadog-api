public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentSearchResponseIncidentsData: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentResponseData

        @inline(never)
        public init(data: Datadog.IncidentResponseData) {
            self.data = data
        }
    }
}
