public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkScheduleInput: Hashable, Sendable, JSON.Coded {
        public var cron: String?
        public var paused: Bool?

        public init(cron: String? = nil, paused: Bool? = nil) {
            self.cron = cron
            self.paused = paused
        }
    }
}
