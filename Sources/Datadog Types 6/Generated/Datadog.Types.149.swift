public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMMetricUniqueness: Hashable, Sendable, JSON.Coded {
        public var when: Datadog.RUMMetricUniqueness.When

        public init(when: Datadog.RUMMetricUniqueness.When) {
            self.when = when
        }
    }
}

extension Datadog.RUMMetricUniqueness.When {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "match": .match
            case "end": .end
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .match: "match"
        case .end: "end"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMMetricUniqueness {
    public enum When: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case match
        case end
        case other(String)
    }
}
