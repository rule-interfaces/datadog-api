public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkSessionSummary: Hashable, Sendable, JSON.Coded {
        public var completed: Int64
        public var e2eS: Datadog.GpuBenchmarkSessionDurationStats
        public var started: Int64
        public var perHour: Double?

        public init(completed: Int64, e2eS: Datadog.GpuBenchmarkSessionDurationStats, started: Int64, perHour: Double? = nil) {
            self.completed = completed
            self.e2eS = e2eS
            self.started = started
            self.perHour = perHour
        }
    }
}
