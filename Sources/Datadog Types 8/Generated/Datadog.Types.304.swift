public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationAnomalyFinding: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var headline: String
        public let type: Datadog.TimeseriesAnomalyInvestigationAnomalyFinding.TypeValue

        public init(description: String, headline: String) {
            self.description = description
            self.headline = headline
            self.type = .anomaly
        }

        private init(description: String, headline: String, type: Datadog.TimeseriesAnomalyInvestigationAnomalyFinding.TypeValue) {
            self.description = description
            self.headline = headline
            self.type = type
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationAnomalyFinding.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TimeseriesAnomalyInvestigationAnomalyFinding {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anomaly
    }
}
