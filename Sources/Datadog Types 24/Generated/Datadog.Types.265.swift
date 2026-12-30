public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationAnomaly: Hashable, Sendable, JSON.Coded {
        public var anomalyDetection: Datadog.TimeseriesAnomalyInvestigationDetection
        public var detectedInterval: Datadog.TimeseriesAnomalyInvestigationInterval
        public var displayInterval: Datadog.TimeseriesAnomalyInvestigationInterval
        public var findings: [Datadog.TimeseriesAnomalyInvestigationFinding]
        public var maximumDeviation: Datadog.TimeseriesAnomalyInvestigationMaximumDeviation
        public var series: Datadog.TimeseriesAnomalyInvestigationSeries
        public var tagAnalysis: Datadog.TimeseriesAnomalyInvestigationTagAnalysis
        public var type: Datadog.TimeseriesAnomalyInvestigationAnomaly.TypeValue

        public init(
            anomalyDetection: Datadog.TimeseriesAnomalyInvestigationDetection,
            detectedInterval: Datadog.TimeseriesAnomalyInvestigationInterval,
            displayInterval: Datadog.TimeseriesAnomalyInvestigationInterval,
            findings: [Datadog.TimeseriesAnomalyInvestigationFinding],
            maximumDeviation: Datadog.TimeseriesAnomalyInvestigationMaximumDeviation,
            series: Datadog.TimeseriesAnomalyInvestigationSeries,
            tagAnalysis: Datadog.TimeseriesAnomalyInvestigationTagAnalysis,
            type: Datadog.TimeseriesAnomalyInvestigationAnomaly.TypeValue
        ) {
            self.anomalyDetection = anomalyDetection
            self.detectedInterval = detectedInterval
            self.displayInterval = displayInterval
            self.findings = findings
            self.maximumDeviation = maximumDeviation
            self.series = series
            self.tagAnalysis = tagAnalysis
            self.type = type
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationAnomaly.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "spike": .spike
            case "dip": .dip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .spike: "spike"
        case .dip: "dip"
        case .other(let value): value
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationAnomaly {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case spike
        case dip
        case other(String)
    }
}
