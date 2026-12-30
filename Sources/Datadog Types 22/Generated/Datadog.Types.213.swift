public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.TimeseriesAnomalyInvestigationTimeseriesRequest]

        public init(requests: [Datadog.TimeseriesAnomalyInvestigationTimeseriesRequest]) {
            self.requests = requests
        }
    }
}
