public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkEndpointInput: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var url: String
        public var extraBody: JSON?
        public var headers: [Datadog.GpuBenchmarkHeaderInput]?
        public var serverMetricsUrls: [String]?
        public var streaming: Bool?

        public init(model: String, url: String, extraBody: JSON? = nil, headers: [Datadog.GpuBenchmarkHeaderInput]? = nil, serverMetricsUrls: [String]? = nil, streaming: Bool? = nil) {
            self.model = model
            self.url = url
            self.extraBody = extraBody
            self.headers = headers
            self.serverMetricsUrls = serverMetricsUrls
            self.streaming = streaming
        }
    }
}
