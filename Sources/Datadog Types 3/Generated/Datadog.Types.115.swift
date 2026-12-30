public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkGpu: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var hourPriceUsd: Double?
        public var type: String?

        public init(count: Int64? = nil, hourPriceUsd: Double? = nil, type: String? = nil) {
            self.count = count
            self.hourPriceUsd = hourPriceUsd
            self.type = type
        }
    }
}
