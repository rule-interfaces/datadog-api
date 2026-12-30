public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineOpentelemetrySourceHttp: Hashable, Sendable, JSON.Coded {
        public var headers: [String]?

        public init(headers: [String]? = nil) {
            self.headers = headers
        }
    }
}
