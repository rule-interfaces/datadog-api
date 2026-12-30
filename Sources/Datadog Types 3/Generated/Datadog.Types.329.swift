public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatgridTextFormatMatch: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.HeatgridTextFormatMatch.TypeValue
        public var value: String

        public init(type: Datadog.HeatgridTextFormatMatch.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension Datadog.HeatgridTextFormatMatch.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "is_not": .isNot
            case "contains": .contains
            case "does_not_contain": .doesNotContain
            case "starts_with": .startsWith
            case "ends_with": .endsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .isNot: "is_not"
        case .contains: "contains"
        case .doesNotContain: "does_not_contain"
        case .startsWith: "starts_with"
        case .endsWith: "ends_with"
        case .other(let value): value
        }
    }
}

extension Datadog.HeatgridTextFormatMatch {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case isNot
        case contains
        case doesNotContain
        case startsWith
        case endsWith
        case other(String)
    }
}
