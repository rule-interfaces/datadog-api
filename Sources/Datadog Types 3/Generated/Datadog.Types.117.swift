public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkTargets: Hashable, Sendable, JSON.Coded {
        public var itlMs: Double?
        public var ttftMs: Double?

        public init(itlMs: Double? = nil, ttftMs: Double? = nil) {
            self.itlMs = itlMs
            self.ttftMs = ttftMs
        }
    }
}
