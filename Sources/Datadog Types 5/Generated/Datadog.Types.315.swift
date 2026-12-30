public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineDatabaseSourceQueryExecution: Hashable, Sendable, JSON.Coded {
        public var mode: Datadog.ObservabilityPipelineDatabaseSourceQueryExecution.Mode
        public var column: String?
        public var startValue: String?

        public init(mode: Datadog.ObservabilityPipelineDatabaseSourceQueryExecution.Mode, column: String? = nil, startValue: String? = nil) {
            self.mode = mode
            self.column = column
            self.startValue = startValue
        }
    }
}

extension Datadog.ObservabilityPipelineDatabaseSourceQueryExecution.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "batch": .batch
            case "incremental": .incremental
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .batch: "batch"
        case .incremental: "incremental"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineDatabaseSourceQueryExecution {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case batch
        case incremental
        case other(String)
    }
}
