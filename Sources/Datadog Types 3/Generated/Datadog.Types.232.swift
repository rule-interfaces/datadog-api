public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoricalJobFailure: Hashable, Sendable, JSON.Coded {
        public var hint: String?
        public var reason: Datadog.HistoricalJobFailure.Reason?

        public init(hint: String? = nil, reason: Datadog.HistoricalJobFailure.Reason? = nil) {
            self.hint = hint
            self.reason = reason
        }
    }
}

extension Datadog.HistoricalJobFailure.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rule_configuration": .ruleConfiguration
            case "query_too_expensive": .queryTooExpensive
            case "internal_error": .internalError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ruleConfiguration: "rule_configuration"
        case .queryTooExpensive: "query_too_expensive"
        case .internalError: "internal_error"
        case .other(let value): value
        }
    }
}

extension Datadog.HistoricalJobFailure {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ruleConfiguration
        case queryTooExpensive
        case internalError
        case other(String)
    }
}
