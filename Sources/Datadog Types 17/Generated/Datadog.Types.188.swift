public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkConnectionTestAttributes: Hashable, Sendable, JSON.Coded {
        public var endpoint: Datadog.GpuBenchmarkEndpoint
        public var latencyMs: Double
        public var ok: Bool
        public var outputTokens: Int64
        public var streamed: Bool
        public var ttftMs: Double
        public var error: String?
        public var httpStatus: Int64?
        public var modelListed: Bool?

        public init(
            endpoint: Datadog.GpuBenchmarkEndpoint,
            latencyMs: Double,
            ok: Bool,
            outputTokens: Int64,
            streamed: Bool,
            ttftMs: Double,
            error: String? = nil,
            httpStatus: Int64? = nil,
            modelListed: Bool? = nil
        ) {
            self.endpoint = endpoint
            self.latencyMs = latencyMs
            self.ok = ok
            self.outputTokens = outputTokens
            self.streamed = streamed
            self.ttftMs = ttftMs
            self.error = error
            self.httpStatus = httpStatus
            self.modelListed = modelListed
        }
    }
}
