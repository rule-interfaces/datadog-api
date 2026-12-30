public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkSweepCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var kind: Datadog.GpuBenchmarkSweepCreateAttributes.Kind
        public var concurrencyLevels: [Int64]?
        public var goodputThreshold: Double?
        public var maxConcurrency: Int64?
        public var minConcurrency: Int64?

        public init(
            kind: Datadog.GpuBenchmarkSweepCreateAttributes.Kind,
            concurrencyLevels: [Int64]? = nil,
            goodputThreshold: Double? = nil,
            maxConcurrency: Int64? = nil,
            minConcurrency: Int64? = nil
        ) {
            self.kind = kind
            self.concurrencyLevels = concurrencyLevels
            self.goodputThreshold = goodputThreshold
            self.maxConcurrency = maxConcurrency
            self.minConcurrency = minConcurrency
        }
    }
}

extension Datadog.GpuBenchmarkSweepCreateAttributes.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "search": .search
            case "curve": .curve
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .search: "search"
        case .curve: "curve"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkSweepCreateAttributes {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case search
        case curve
        case other(String)
    }
}
