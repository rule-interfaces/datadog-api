public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TimeseriesAnomalyInvestigationRequestAttributes
        public let type: Datadog.TimeseriesAnomalyInvestigationRequestData.TypeValue

        public init(attributes: Datadog.TimeseriesAnomalyInvestigationRequestAttributes) {
            self.attributes = attributes
            self.type = .timeseriesAnomalyInvestigation
        }

        private init(attributes: Datadog.TimeseriesAnomalyInvestigationRequestAttributes, type: Datadog.TimeseriesAnomalyInvestigationRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TimeseriesAnomalyInvestigationRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timeseriesAnomalyInvestigation = "timeseries_anomaly_investigation"
    }
}
