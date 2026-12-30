public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineRsyslogDestination: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var inputs: [String]
        public let type: Datadog.ObservabilityPipelineRsyslogDestination.TypeValue
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var endpointUrlKey: String?
        public var keepalive: Int64?
        public var tls: Datadog.ObservabilityPipelineTls?

        public init(
            id: String,
            inputs: [String],
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            endpointUrlKey: String? = nil,
            keepalive: Int64? = nil,
            tls: Datadog.ObservabilityPipelineTls? = nil
        ) {
            self.id = id
            self.inputs = inputs
            self.buffer = buffer
            self.endpointUrlKey = endpointUrlKey
            self.keepalive = keepalive
            self.tls = tls
            self.type = .rsyslog
        }

        private init(
            id: String,
            inputs: [String],
            type: Datadog.ObservabilityPipelineRsyslogDestination.TypeValue,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            endpointUrlKey: String?,
            keepalive: Int64?,
            tls: Datadog.ObservabilityPipelineTls?
        ) {
            self.id = id
            self.inputs = inputs
            self.type = type
            self.buffer = buffer
            self.endpointUrlKey = endpointUrlKey
            self.keepalive = keepalive
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineRsyslogDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineRsyslogDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rsyslog
    }
}
