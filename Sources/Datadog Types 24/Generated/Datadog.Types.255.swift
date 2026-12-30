public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationResult: Hashable, Sendable, JSON.Coded {
        public var anomalies: [Datadog.TimeseriesAnomalyInvestigationAnomaly]
        public let status: Datadog.TimeseriesAnomalyInvestigationResult.Status

        public init(anomalies: [Datadog.TimeseriesAnomalyInvestigationAnomaly]) {
            self.anomalies = anomalies
            self.status = .complete
        }

        private init(anomalies: [Datadog.TimeseriesAnomalyInvestigationAnomaly], status: Datadog.TimeseriesAnomalyInvestigationResult.Status) {
            self.anomalies = anomalies
            self.status = status
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationResult.Status {
    public var description: String { rawValue }
}

extension Datadog.TimeseriesAnomalyInvestigationResult {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case complete
    }
}
