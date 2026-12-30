public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserJourneyFormulaCompute: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.UserJourneyFormulaCompute.Aggregation
        public var interval: Double?
        public var metric: Datadog.UserJourneyFormulaCompute.Metric?
        public var target: Datadog.UserJourneySearchTarget?

        public init(
            aggregation: Datadog.UserJourneyFormulaCompute.Aggregation,
            interval: Double? = nil,
            metric: Datadog.UserJourneyFormulaCompute.Metric? = nil,
            target: Datadog.UserJourneySearchTarget? = nil
        ) {
            self.aggregation = aggregation
            self.interval = interval
            self.metric = metric
            self.target = target
        }
    }
}

extension Datadog.UserJourneyFormulaCompute.Aggregation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "cardinality": .cardinality
            case "median": .median
            case "pc75": .pc75
            case "pc90": .pc90
            case "pc95": .pc95
            case "pc98": .pc98
            case "pc99": .pc99
            case "sum": .sum
            case "min": .min
            case "max": .max
            case "avg": .avg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .cardinality: "cardinality"
        case .median: "median"
        case .pc75: "pc75"
        case .pc90: "pc90"
        case .pc95: "pc95"
        case .pc98: "pc98"
        case .pc99: "pc99"
        case .sum: "sum"
        case .min: "min"
        case .max: "max"
        case .avg: "avg"
        case .other(let value): value
        }
    }
}

extension Datadog.UserJourneyFormulaCompute.Metric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "__dd.conversion": .ddConversion
            case "__dd.conversion_rate": .ddConversionRate
            case "__dd.time_to_convert": .ddTimeToConvert
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ddConversion: "__dd.conversion"
        case .ddConversionRate: "__dd.conversion_rate"
        case .ddTimeToConvert: "__dd.time_to_convert"
        case .other(let value): value
        }
    }
}

extension Datadog.UserJourneyFormulaCompute {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case cardinality
        case median
        case pc75
        case pc90
        case pc95
        case pc98
        case pc99
        case sum
        case min
        case max
        case avg
        case other(String)
    }
}

extension Datadog.UserJourneyFormulaCompute {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ddConversion
        case ddConversionRate
        case ddTimeToConvert
        case other(String)
    }
}
