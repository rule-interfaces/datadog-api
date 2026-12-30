public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkSchedule: Hashable, Sendable, JSON.Coded {
        public var cron: String
        public var paused: Bool
        public var setBy: String?

        public init(cron: String, paused: Bool, setBy: String? = nil) {
            self.cron = cron
            self.paused = paused
            self.setBy = setBy
        }
    }
}
