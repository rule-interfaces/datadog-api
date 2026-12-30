public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkEndpointUpdate: Hashable, Sendable, JSON.Coded {
        public var extraBody: JSON?
        public var headers: [Datadog.GpuBenchmarkHeaderInput]?
        public var model: String?
        public var serverMetricsUrls: [String]?
        public var streaming: Bool?
        public var url: String?

        public init(extraBody: JSON? = nil, headers: [Datadog.GpuBenchmarkHeaderInput]? = nil, model: String? = nil, serverMetricsUrls: [String]? = nil, streaming: Bool? = nil, url: String? = nil) {
            self.extraBody = extraBody
            self.headers = headers
            self.model = model
            self.serverMetricsUrls = serverMetricsUrls
            self.streaming = streaming
            self.url = url
        }
    }
}
