public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelinePrometheusRemoteWriteDestination: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var inputs: [String]
        public let type: Datadog.ObservabilityPipelinePrometheusRemoteWriteDestination.TypeValue
        public var authStrategy: Datadog.ObservabilityPipelinePrometheusRemoteWriteDestination.AuthStrategy?
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var defaultNamespace: String?
        public var endpointUrlKey: String?
        public var passwordKey: String?
        public var tenantId: String?
        public var tls: Datadog.ObservabilityPipelineClientTls?
        public var tokenKey: String?
        public var usernameKey: String?

        public init(
            id: String,
            inputs: [String],
            authStrategy: Datadog.ObservabilityPipelinePrometheusRemoteWriteDestination.AuthStrategy? = nil,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            defaultNamespace: String? = nil,
            endpointUrlKey: String? = nil,
            passwordKey: String? = nil,
            tenantId: String? = nil,
            tls: Datadog.ObservabilityPipelineClientTls? = nil,
            tokenKey: String? = nil,
            usernameKey: String? = nil
        ) {
            self.id = id
            self.inputs = inputs
            self.authStrategy = authStrategy
            self.buffer = buffer
            self.defaultNamespace = defaultNamespace
            self.endpointUrlKey = endpointUrlKey
            self.passwordKey = passwordKey
            self.tenantId = tenantId
            self.tls = tls
            self.tokenKey = tokenKey
            self.usernameKey = usernameKey
            self.type = .prometheusRemoteWrite
        }

        private init(
            id: String,
            inputs: [String],
            type: Datadog.ObservabilityPipelinePrometheusRemoteWriteDestination.TypeValue,
            authStrategy: Datadog.ObservabilityPipelinePrometheusRemoteWriteDestination.AuthStrategy?,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            defaultNamespace: String?,
            endpointUrlKey: String?,
            passwordKey: String?,
            tenantId: String?,
            tls: Datadog.ObservabilityPipelineClientTls?,
            tokenKey: String?,
            usernameKey: String?
        ) {
            self.id = id
            self.inputs = inputs
            self.type = type
            self.authStrategy = authStrategy
            self.buffer = buffer
            self.defaultNamespace = defaultNamespace
            self.endpointUrlKey = endpointUrlKey
            self.passwordKey = passwordKey
            self.tenantId = tenantId
            self.tls = tls
            self.tokenKey = tokenKey
            self.usernameKey = usernameKey
        }
    }
}

extension Datadog.ObservabilityPipelinePrometheusRemoteWriteDestination.AuthStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "basic": .basic
            case "bearer": .bearer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .basic: "basic"
        case .bearer: "bearer"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelinePrometheusRemoteWriteDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelinePrometheusRemoteWriteDestination {
    public enum AuthStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case basic
        case bearer
        case other(String)
    }
}

extension Datadog.ObservabilityPipelinePrometheusRemoteWriteDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prometheusRemoteWrite = "prometheus_remote_write"
    }
}
