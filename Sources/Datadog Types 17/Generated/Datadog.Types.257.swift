public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkRunSummary: Hashable, Sendable, JSON.Coded {
        public var itlMs: Datadog.GpuBenchmarkLatencyStats
        public var outputTokenThroughput: Double
        public var requestThroughput: Double
        public var totalTokenThroughput: Double
        public var ttftMs: Datadog.GpuBenchmarkLatencyStats
        public var goodRequestFraction: Double?
        public var sessions: Datadog.GpuBenchmarkSessionSummary?
        public var successfulRequestCount: Int64?

        public init(
            itlMs: Datadog.GpuBenchmarkLatencyStats,
            outputTokenThroughput: Double,
            requestThroughput: Double,
            totalTokenThroughput: Double,
            ttftMs: Datadog.GpuBenchmarkLatencyStats,
            goodRequestFraction: Double? = nil,
            sessions: Datadog.GpuBenchmarkSessionSummary? = nil,
            successfulRequestCount: Int64? = nil
        ) {
            self.itlMs = itlMs
            self.outputTokenThroughput = outputTokenThroughput
            self.requestThroughput = requestThroughput
            self.totalTokenThroughput = totalTokenThroughput
            self.ttftMs = ttftMs
            self.goodRequestFraction = goodRequestFraction
            self.sessions = sessions
            self.successfulRequestCount = successfulRequestCount
        }
    }
}
