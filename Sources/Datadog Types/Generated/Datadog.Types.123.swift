public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TimeseriesAnomalyInvestigationResponseAttributes
        public let id: Datadog.TimeseriesAnomalyInvestigationResponseData.Id
        public let type: Datadog.TimeseriesAnomalyInvestigationResponseData.TypeValue

        public init(attributes: Datadog.TimeseriesAnomalyInvestigationResponseAttributes) {
            self.attributes = attributes
            self.id = ._0
            self.type = .timeseriesAnomalyInvestigation
        }

        private init(
            attributes: Datadog.TimeseriesAnomalyInvestigationResponseAttributes,
            id: Datadog.TimeseriesAnomalyInvestigationResponseData.Id,
            type: Datadog.TimeseriesAnomalyInvestigationResponseData.TypeValue
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationResponseData.Id {
    public var description: String { rawValue }
}

extension Datadog.TimeseriesAnomalyInvestigationResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TimeseriesAnomalyInvestigationResponseData {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _0 = "0"
    }
}

extension Datadog.TimeseriesAnomalyInvestigationResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timeseriesAnomalyInvestigation = "timeseries_anomaly_investigation"
    }
}
