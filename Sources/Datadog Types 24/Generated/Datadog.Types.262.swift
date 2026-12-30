public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineHttpServerSource: Hashable, Sendable, JSON.Coded {
        public var authStrategy: Datadog.ObservabilityPipelineHttpServerSource.AuthStrategy
        public var decoding: Datadog.ObservabilityPipelineHttpServerSource.Decoding
        public var id: String
        public let type: Datadog.ObservabilityPipelineHttpServerSource.TypeValue
        public var addressKey: String?
        public var customKey: String?
        public var headers: [String]?
        public var passwordKey: String?
        public var tls: Datadog.ObservabilityPipelineMtlsServerTlsWithClientIdentity?
        public var usernameKey: String?
        public var validTokens: [Datadog.ObservabilityPipelineHttpServerSourceValidToken]?

        public init(
            authStrategy: Datadog.ObservabilityPipelineHttpServerSource.AuthStrategy,
            decoding: Datadog.ObservabilityPipelineHttpServerSource.Decoding,
            id: String,
            addressKey: String? = nil,
            customKey: String? = nil,
            headers: [String]? = nil,
            passwordKey: String? = nil,
            tls: Datadog.ObservabilityPipelineMtlsServerTlsWithClientIdentity? = nil,
            usernameKey: String? = nil,
            validTokens: [Datadog.ObservabilityPipelineHttpServerSourceValidToken]? = nil
        ) {
            self.authStrategy = authStrategy
            self.decoding = decoding
            self.id = id
            self.addressKey = addressKey
            self.customKey = customKey
            self.headers = headers
            self.passwordKey = passwordKey
            self.tls = tls
            self.usernameKey = usernameKey
            self.validTokens = validTokens
            self.type = .httpServer
        }

        private init(
            authStrategy: Datadog.ObservabilityPipelineHttpServerSource.AuthStrategy,
            decoding: Datadog.ObservabilityPipelineHttpServerSource.Decoding,
            id: String,
            type: Datadog.ObservabilityPipelineHttpServerSource.TypeValue,
            addressKey: String?,
            customKey: String?,
            headers: [String]?,
            passwordKey: String?,
            tls: Datadog.ObservabilityPipelineMtlsServerTlsWithClientIdentity?,
            usernameKey: String?,
            validTokens: [Datadog.ObservabilityPipelineHttpServerSourceValidToken]?
        ) {
            self.authStrategy = authStrategy
            self.decoding = decoding
            self.id = id
            self.type = type
            self.addressKey = addressKey
            self.customKey = customKey
            self.headers = headers
            self.passwordKey = passwordKey
            self.tls = tls
            self.usernameKey = usernameKey
            self.validTokens = validTokens
        }
    }
}

extension Datadog.ObservabilityPipelineHttpServerSource.AuthStrategy {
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

extension Datadog.ObservabilityPipelineHttpServerSource.Decoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bytes": .bytes
            case "gelf": .gelf
            case "json": .json
            case "syslog": .syslog
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bytes: "bytes"
        case .gelf: "gelf"
        case .json: "json"
        case .syslog: "syslog"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineHttpServerSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineHttpServerSource {
    public enum AuthStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case plain
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineHttpServerSource {
    public enum Decoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bytes
        case gelf
        case json
        case syslog
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineHttpServerSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpServer = "http_server"
    }
}
