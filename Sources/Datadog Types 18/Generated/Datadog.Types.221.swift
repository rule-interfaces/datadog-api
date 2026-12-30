public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineHttpClientDestination: Hashable, Sendable, JSON.Coded {
        public let encoding: Datadog.ObservabilityPipelineHttpClientDestination.Encoding
        public var id: String
        public var inputs: [String]
        public let type: Datadog.ObservabilityPipelineHttpClientDestination.TypeValue
        public var authStrategy: Datadog.ObservabilityPipelineHttpClientDestination.AuthStrategy?
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var compression: Datadog.ObservabilityPipelineHttpClientDestinationCompression?
        public var customKey: String?
        public var passwordKey: String?
        public var tls: Datadog.ObservabilityPipelineClientTls?
        public var tokenKey: String?
        public var uriKey: String?
        public var usernameKey: String?

        public init(
            id: String,
            inputs: [String],
            authStrategy: Datadog.ObservabilityPipelineHttpClientDestination.AuthStrategy? = nil,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            compression: Datadog.ObservabilityPipelineHttpClientDestinationCompression? = nil,
            customKey: String? = nil,
            passwordKey: String? = nil,
            tls: Datadog.ObservabilityPipelineClientTls? = nil,
            tokenKey: String? = nil,
            uriKey: String? = nil,
            usernameKey: String? = nil
        ) {
            self.id = id
            self.inputs = inputs
            self.authStrategy = authStrategy
            self.buffer = buffer
            self.compression = compression
            self.customKey = customKey
            self.passwordKey = passwordKey
            self.tls = tls
            self.tokenKey = tokenKey
            self.uriKey = uriKey
            self.usernameKey = usernameKey
            self.encoding = .json
            self.type = .httpClient
        }

        private init(
            encoding: Datadog.ObservabilityPipelineHttpClientDestination.Encoding,
            id: String,
            inputs: [String],
            type: Datadog.ObservabilityPipelineHttpClientDestination.TypeValue,
            authStrategy: Datadog.ObservabilityPipelineHttpClientDestination.AuthStrategy?,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            compression: Datadog.ObservabilityPipelineHttpClientDestinationCompression?,
            customKey: String?,
            passwordKey: String?,
            tls: Datadog.ObservabilityPipelineClientTls?,
            tokenKey: String?,
            uriKey: String?,
            usernameKey: String?
        ) {
            self.encoding = encoding
            self.id = id
            self.inputs = inputs
            self.type = type
            self.authStrategy = authStrategy
            self.buffer = buffer
            self.compression = compression
            self.customKey = customKey
            self.passwordKey = passwordKey
            self.tls = tls
            self.tokenKey = tokenKey
            self.uriKey = uriKey
            self.usernameKey = usernameKey
        }
    }
}

extension Datadog.ObservabilityPipelineHttpClientDestination.AuthStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "basic": .basic
            case "bearer": .bearer
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .basic: "basic"
        case .bearer: "bearer"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineHttpClientDestination.Encoding {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineHttpClientDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineHttpClientDestination {
    public enum AuthStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case basic
        case bearer
        case custom
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineHttpClientDestination {
    public enum Encoding: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case json
    }
}

extension Datadog.ObservabilityPipelineHttpClientDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpClient = "http_client"
    }
}
