public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineReduceProcessorMergeStrategy: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var strategy: Datadog.ObservabilityPipelineReduceProcessorMergeStrategy.Strategy

        public init(path: String, strategy: Datadog.ObservabilityPipelineReduceProcessorMergeStrategy.Strategy) {
            self.path = path
            self.strategy = strategy
        }
    }
}

extension Datadog.ObservabilityPipelineReduceProcessorMergeStrategy.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "discard": .discard
            case "retain": .retain
            case "sum": .sum
            case "max": .max
            case "min": .min
            case "array": .array
            case "concat": .concat
            case "concat_newline": .concatNewline
            case "concat_raw": .concatRaw
            case "shortest_array": .shortestArray
            case "longest_array": .longestArray
            case "flat_unique": .flatUnique
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .discard: "discard"
        case .retain: "retain"
        case .sum: "sum"
        case .max: "max"
        case .min: "min"
        case .array: "array"
        case .concat: "concat"
        case .concatNewline: "concat_newline"
        case .concatRaw: "concat_raw"
        case .shortestArray: "shortest_array"
        case .longestArray: "longest_array"
        case .flatUnique: "flat_unique"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineReduceProcessorMergeStrategy {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case discard
        case retain
        case sum
        case max
        case min
        case array
        case concat
        case concatNewline
        case concatRaw
        case shortestArray
        case longestArray
        case flatUnique
        case other(String)
    }
}
