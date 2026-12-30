public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityDataScannerCondition: Hashable, Sendable, JSON.Coded {
        public var `operator`: Datadog.ApplicationSecurityDataScannerCondition.Operator
        public var parameters: Datadog.ApplicationSecurityDataScannerConditionParameters

        public init(operator: Datadog.ApplicationSecurityDataScannerCondition.Operator, parameters: Datadog.ApplicationSecurityDataScannerConditionParameters) {
            self.`operator` = `operator`
            self.parameters = parameters
        }
    }
}

extension Datadog.ApplicationSecurityDataScannerCondition.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "match_regex": .matchRegex
            case "match_regex_with_checksum": .matchRegexWithChecksum
            case "phrase_match": .phraseMatch
            case "exact_match": .exactMatch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .matchRegex: "match_regex"
        case .matchRegexWithChecksum: "match_regex_with_checksum"
        case .phraseMatch: "phrase_match"
        case .exactMatch: "exact_match"
        case .other(let value): value
        }
    }
}

extension Datadog.ApplicationSecurityDataScannerCondition {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case matchRegex
        case matchRegexWithChecksum
        case phraseMatch
        case exactMatch
        case other(String)
    }
}
