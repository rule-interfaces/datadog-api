public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationSortField: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var direction: Datadog.LLMObsExperimentationSortField.Direction?

        public init(field: String, direction: Datadog.LLMObsExperimentationSortField.Direction? = nil) {
            self.field = field
            self.direction = direction
        }
    }
}

extension Datadog.LLMObsExperimentationSortField.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsExperimentationSortField {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
