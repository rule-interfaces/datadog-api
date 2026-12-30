public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSplunkTcpSource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ObservabilityPipelineSplunkTcpSource.TypeValue
        public var addressKey: String?
        public var maxConnectionDurationSecs: Int64?
        public var tls: Datadog.ObservabilityPipelineMtlsServerTlsWithClientIdentity?

        public init(id: String, addressKey: String? = nil, maxConnectionDurationSecs: Int64? = nil, tls: Datadog.ObservabilityPipelineMtlsServerTlsWithClientIdentity? = nil) {
            self.id = id
            self.addressKey = addressKey
            self.maxConnectionDurationSecs = maxConnectionDurationSecs
            self.tls = tls
            self.type = .splunkTcp
        }

        private init(
            id: String,
            type: Datadog.ObservabilityPipelineSplunkTcpSource.TypeValue,
            addressKey: String?,
            maxConnectionDurationSecs: Int64?,
            tls: Datadog.ObservabilityPipelineMtlsServerTlsWithClientIdentity?
        ) {
            self.id = id
            self.type = type
            self.addressKey = addressKey
            self.maxConnectionDurationSecs = maxConnectionDurationSecs
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineSplunkTcpSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSplunkTcpSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case splunkTcp = "splunk_tcp"
    }
}
