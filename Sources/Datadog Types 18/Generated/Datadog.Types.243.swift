public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSyslogNgDestination: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var inputs: [String]
        public let type: Datadog.ObservabilityPipelineSyslogNgDestination.TypeValue
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var endpointUrlKey: String?
        public var keepalive: Int64?
        public var tls: Datadog.ObservabilityPipelineClientTls?

        public init(
            id: String,
            inputs: [String],
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            endpointUrlKey: String? = nil,
            keepalive: Int64? = nil,
            tls: Datadog.ObservabilityPipelineClientTls? = nil
        ) {
            self.id = id
            self.inputs = inputs
            self.buffer = buffer
            self.endpointUrlKey = endpointUrlKey
            self.keepalive = keepalive
            self.tls = tls
            self.type = .syslogNg
        }

        private init(
            id: String,
            inputs: [String],
            type: Datadog.ObservabilityPipelineSyslogNgDestination.TypeValue,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            endpointUrlKey: String?,
            keepalive: Int64?,
            tls: Datadog.ObservabilityPipelineClientTls?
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

extension Datadog.ObservabilityPipelineSyslogNgDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSyslogNgDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case syslogNg = "syslog_ng"
    }
}
