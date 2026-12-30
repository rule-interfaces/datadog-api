public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkSweepResult: Hashable, Sendable, JSON.Coded {
        public var kind: Datadog.GpuBenchmarkSweepResult.Kind
        public var concurrency: Int64?

        public init(kind: Datadog.GpuBenchmarkSweepResult.Kind, concurrency: Int64? = nil) {
            self.kind = kind
            self.concurrency = concurrency
        }
    }
}

extension Datadog.GpuBenchmarkSweepResult.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "found": .found
            case "reached_max": .reachedMax
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .found: "found"
        case .reachedMax: "reached_max"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkSweepResult {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case found
        case reachedMax
        case none
        case other(String)
    }
}
