public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationResponseMeta: Hashable, Sendable, JSON.Coded {
        public var fromDate: Int64
        public var interval: Int64
        public var queries: [Datadog.TimeseriesAnomalyInvestigationQueryStatus]
        public let resType: Datadog.TimeseriesAnomalyInvestigationResponseMeta.ResType
        public var resultsWarnings: [Datadog.TimeseriesAnomalyInvestigationResultsWarning]
        public var toDate: Int64

        public init(
            fromDate: Int64,
            interval: Int64,
            queries: [Datadog.TimeseriesAnomalyInvestigationQueryStatus],
            resultsWarnings: [Datadog.TimeseriesAnomalyInvestigationResultsWarning],
            toDate: Int64
        ) {
            self.fromDate = fromDate
            self.interval = interval
            self.queries = queries
            self.resultsWarnings = resultsWarnings
            self.toDate = toDate
            self.resType = .timeseriesAnomalyInvestigation
        }

        private init(
            fromDate: Int64,
            interval: Int64,
            queries: [Datadog.TimeseriesAnomalyInvestigationQueryStatus],
            resType: Datadog.TimeseriesAnomalyInvestigationResponseMeta.ResType,
            resultsWarnings: [Datadog.TimeseriesAnomalyInvestigationResultsWarning],
            toDate: Int64
        ) {
            self.fromDate = fromDate
            self.interval = interval
            self.queries = queries
            self.resType = resType
            self.resultsWarnings = resultsWarnings
            self.toDate = toDate
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationResponseMeta.ResType {
    public var description: String { rawValue }
}

extension Datadog.TimeseriesAnomalyInvestigationResponseMeta {
    public enum ResType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timeseriesAnomalyInvestigation = "timeseries_anomaly_investigation"
    }
}
