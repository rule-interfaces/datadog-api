public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TimeseriesAnomalyInvestigationResponseData
        public var meta: Datadog.TimeseriesAnomalyInvestigationResponseMeta

        public init(data: Datadog.TimeseriesAnomalyInvestigationResponseData, meta: Datadog.TimeseriesAnomalyInvestigationResponseMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
