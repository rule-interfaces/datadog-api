public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkEndpoint: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var streaming: Bool
        public var url: String
        public var extraBody: JSON?
        public var headers: [Datadog.GpuBenchmarkHeaderName]?
        public var serverMetricsUrls: [String]?

        public init(model: String, streaming: Bool, url: String, extraBody: JSON? = nil, headers: [Datadog.GpuBenchmarkHeaderName]? = nil, serverMetricsUrls: [String]? = nil) {
            self.model = model
            self.streaming = streaming
            self.url = url
            self.extraBody = extraBody
            self.headers = headers
            self.serverMetricsUrls = serverMetricsUrls
        }
    }
}
