public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelinePrometheusRemoteWriteSource: Hashable, Sendable, JSON.Coded {
        public var authStrategy: Datadog.ObservabilityPipelinePrometheusRemoteWriteSource.AuthStrategy
        public var id: String
        public var path: String
        public let type: Datadog.ObservabilityPipelinePrometheusRemoteWriteSource.TypeValue
        public var addressKey: String?
        public var passwordKey: String?
        public var tls: Datadog.ObservabilityPipelineMtlsServerTls?
        public var usernameKey: String?
        public var validTokens: [Datadog.ObservabilityPipelinePrometheusRemoteWriteSourceValidToken]?

        public init(
            authStrategy: Datadog.ObservabilityPipelinePrometheusRemoteWriteSource.AuthStrategy,
            id: String,
            path: String,
            addressKey: String? = nil,
            passwordKey: String? = nil,
            tls: Datadog.ObservabilityPipelineMtlsServerTls? = nil,
            usernameKey: String? = nil,
            validTokens: [Datadog.ObservabilityPipelinePrometheusRemoteWriteSourceValidToken]? = nil
        ) {
            self.authStrategy = authStrategy
            self.id = id
            self.path = path
            self.addressKey = addressKey
            self.passwordKey = passwordKey
            self.tls = tls
            self.usernameKey = usernameKey
            self.validTokens = validTokens
            self.type = .prometheusRemoteWrite
        }

        private init(
            authStrategy: Datadog.ObservabilityPipelinePrometheusRemoteWriteSource.AuthStrategy,
            id: String,
            path: String,
            type: Datadog.ObservabilityPipelinePrometheusRemoteWriteSource.TypeValue,
            addressKey: String?,
            passwordKey: String?,
            tls: Datadog.ObservabilityPipelineMtlsServerTls?,
            usernameKey: String?,
            validTokens: [Datadog.ObservabilityPipelinePrometheusRemoteWriteSourceValidToken]?
        ) {
            self.authStrategy = authStrategy
            self.id = id
            self.path = path
            self.type = type
            self.addressKey = addressKey
            self.passwordKey = passwordKey
            self.tls = tls
            self.usernameKey = usernameKey
            self.validTokens = validTokens
        }
    }
}

extension Datadog.ObservabilityPipelinePrometheusRemoteWriteSource.AuthStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "plain": .plain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .plain: "plain"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelinePrometheusRemoteWriteSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelinePrometheusRemoteWriteSource {
    public enum AuthStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case plain
        case other(String)
    }
}

extension Datadog.ObservabilityPipelinePrometheusRemoteWriteSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prometheusRemoteWrite = "prometheus_remote_write"
    }
}
