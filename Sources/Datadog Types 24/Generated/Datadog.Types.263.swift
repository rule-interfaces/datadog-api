public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSplunkHecSource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ObservabilityPipelineSplunkHecSource.TypeValue
        public var addressKey: String?
        public var storeHecToken: Bool?
        public var tls: Datadog.ObservabilityPipelineMtlsServerTlsWithClientIdentity?
        public var validTokens: [Datadog.ObservabilityPipelineSplunkHecSourceValidToken]?

        public init(
            id: String,
            addressKey: String? = nil,
            storeHecToken: Bool? = nil,
            tls: Datadog.ObservabilityPipelineMtlsServerTlsWithClientIdentity? = nil,
            validTokens: [Datadog.ObservabilityPipelineSplunkHecSourceValidToken]? = nil
        ) {
            self.id = id
            self.addressKey = addressKey
            self.storeHecToken = storeHecToken
            self.tls = tls
            self.validTokens = validTokens
            self.type = .splunkHec
        }

        private init(
            id: String,
            type: Datadog.ObservabilityPipelineSplunkHecSource.TypeValue,
            addressKey: String?,
            storeHecToken: Bool?,
            tls: Datadog.ObservabilityPipelineMtlsServerTlsWithClientIdentity?,
            validTokens: [Datadog.ObservabilityPipelineSplunkHecSourceValidToken]?
        ) {
            self.id = id
            self.type = type
            self.addressKey = addressKey
            self.storeHecToken = storeHecToken
            self.tls = tls
            self.validTokens = validTokens
        }
    }
}

extension Datadog.ObservabilityPipelineSplunkHecSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSplunkHecSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case splunkHec = "splunk_hec"
    }
}
