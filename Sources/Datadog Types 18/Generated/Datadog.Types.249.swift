public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineOpentelemetryDestination: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var inputs: [String]
        public let type: Datadog.ObservabilityPipelineOpentelemetryDestination.TypeValue
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var httpClientUriKey: String?
        public var tls: Datadog.ObservabilityPipelineTls?

        public init(id: String, inputs: [String], buffer: Datadog.ObservabilityPipelineBufferOptions? = nil, httpClientUriKey: String? = nil, tls: Datadog.ObservabilityPipelineTls? = nil) {
            self.id = id
            self.inputs = inputs
            self.buffer = buffer
            self.httpClientUriKey = httpClientUriKey
            self.tls = tls
            self.type = .opentelemetry
        }

        private init(
            id: String,
            inputs: [String],
            type: Datadog.ObservabilityPipelineOpentelemetryDestination.TypeValue,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            httpClientUriKey: String?,
            tls: Datadog.ObservabilityPipelineTls?
        ) {
            self.id = id
            self.inputs = inputs
            self.type = type
            self.buffer = buffer
            self.httpClientUriKey = httpClientUriKey
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineOpentelemetryDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineOpentelemetryDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case opentelemetry
    }
}
