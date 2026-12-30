public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkDatasetCompleteAttributes: Hashable, Sendable, JSON.Coded {
        public var partCount: Int64

        public init(partCount: Int64) {
            self.partCount = partCount
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkListMeta: Hashable, Sendable, JSON.Coded {
        public var count: Int64?

        public init(count: Int64? = nil) {
            self.count = count
        }
    }
}
