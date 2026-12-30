public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct TimeseriesAnomalyInvestigationDetection: Hashable, Sendable, JSON.Coded {
        public var configurationSource: Datadog.TimeseriesAnomalyInvestigationDetection.ConfigurationSource
        public var profile: String?

        public init(configurationSource: Datadog.TimeseriesAnomalyInvestigationDetection.ConfigurationSource, profile: String? = nil) {
            self.configurationSource = configurationSource
            self.profile = profile
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationDetection.ConfigurationSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request_formula": .requestFormula
            case "watchdog_explains_default": .watchdogExplainsDefault
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requestFormula: "request_formula"
        case .watchdogExplainsDefault: "watchdog_explains_default"
        case .other(let value): value
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationDetection {
    public enum ConfigurationSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requestFormula
        case watchdogExplainsDefault
        case other(String)
    }
}
