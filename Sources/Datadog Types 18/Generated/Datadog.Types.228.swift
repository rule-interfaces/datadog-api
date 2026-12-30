public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineCloudPremDestination: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var inputs: [String]
        public let type: Datadog.ObservabilityPipelineCloudPremDestination.TypeValue
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var endpointUrlKey: String?
        public var tls: Datadog.ObservabilityPipelineClientTls?

        public init(id: String, inputs: [String], buffer: Datadog.ObservabilityPipelineBufferOptions? = nil, endpointUrlKey: String? = nil, tls: Datadog.ObservabilityPipelineClientTls? = nil) {
            self.id = id
            self.inputs = inputs
            self.buffer = buffer
            self.endpointUrlKey = endpointUrlKey
            self.tls = tls
            self.type = .cloudPrem
        }

        private init(
            id: String,
            inputs: [String],
            type: Datadog.ObservabilityPipelineCloudPremDestination.TypeValue,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            endpointUrlKey: String?,
            tls: Datadog.ObservabilityPipelineClientTls?
        ) {
            self.id = id
            self.inputs = inputs
            self.type = type
            self.buffer = buffer
            self.endpointUrlKey = endpointUrlKey
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineCloudPremDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineCloudPremDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudPrem = "cloud_prem"
    }
}
