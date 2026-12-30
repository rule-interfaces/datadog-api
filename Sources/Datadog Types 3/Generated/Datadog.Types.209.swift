public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceInsightQueryConfig: Hashable, Sendable, JSON.Coded {
        public var comparisonShift: String
        public var effectiveTimeWindowDays: Int64
        public var chartType: String?
        public var defaultValue: Int64?
        public var directionality: Datadog.GovernanceInsightQueryConfig.Directionality?

        public init(
            comparisonShift: String,
            effectiveTimeWindowDays: Int64,
            chartType: String? = nil,
            defaultValue: Int64? = nil,
            directionality: Datadog.GovernanceInsightQueryConfig.Directionality? = nil
        ) {
            self.comparisonShift = comparisonShift
            self.effectiveTimeWindowDays = effectiveTimeWindowDays
            self.chartType = chartType
            self.defaultValue = defaultValue
            self.directionality = directionality
        }
    }
}

extension Datadog.GovernanceInsightQueryConfig.Directionality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "neutral": .neutral
            case "increase_better": .increaseBetter
            case "decrease_better": .decreaseBetter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .neutral: "neutral"
        case .increaseBetter: "increase_better"
        case .decreaseBetter: "decrease_better"
        case .other(let value): value
        }
    }
}

extension Datadog.GovernanceInsightQueryConfig {
    public enum Directionality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case neutral
        case increaseBetter
        case decreaseBetter
        case other(String)
    }
}
